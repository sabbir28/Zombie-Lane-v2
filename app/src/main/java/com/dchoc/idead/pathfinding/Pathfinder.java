package com.dchoc.idead.pathfinding;

import com.dchoc.collection.BinaryHeap;
import com.dchoc.idead.isometric.IsometricScene;
import com.dchoc.idead.isometric.IsometricTile;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public class Pathfinder {
    public static final boolean ALLOW_DIAGONAL_MOVES = true;
    public static final int DIAGONAL_COST = 14;
    public static final int INITIAL_PATH_CAPACITY = 48;
    public static final int INITIAL_TILE_CAPACITY = 24;
    public static final int VERTICAL_COST = 10;
    private static Pathfinder smInstance;
    private Vector mAccessible;
    private BinaryHeap mOpen;
    private Vector mPath;
    private short mPathID;
    private short mAccessiblePathID;
    private IsometricScene mScene;

    public Pathfinder(IsometricScene isometricScene) {
        this.mScene = isometricScene;
        smInstance = this;
        this.mPathID = (short) 0;
        this.mAccessiblePathID = (short) 0;
        this.mPath = new Vector(48);
        this.mOpen = new BinaryHeap((isometricScene.getColumns() * isometricScene.getRows()) / 2);
        this.mAccessible = new Vector(isometricScene.getColumns() * isometricScene.getRows());
    }

    private void addToOpen(PathNode pathNode, int i, int i2, PathNode pathNode2) {
        pathNode.setCost((short) i, (short) i2);
        pathNode.setParent(pathNode2);
        this.mOpen.add(pathNode);
        pathNode.setOpen(true);
    }

    private int calculateHeurestic(PathNode pathNode, PathNode pathNode2) {
        return (pathNode.getColumn() == pathNode2.getColumn() || pathNode.getRow() == pathNode2.getRow()) ? ((Math.abs(pathNode2.getColumn() - pathNode.getColumn()) + Math.abs(pathNode2.getRow() - pathNode.getRow())) * 10) + 10 : ((Math.abs(pathNode2.getColumn() - pathNode.getColumn()) + Math.abs(pathNode2.getRow() - pathNode.getRow())) * 10) + 14;
    }

    public static Pathfinder getInstance() {
        return smInstance;
    }

    private short nextPathID() {
        this.mPathID = (short) (this.mPathID + 1);
        // Reserve 0 for uninitialized PathNodes so short wraparound still resets node state.
        if (this.mPathID == 0) {
            this.mPathID = 1;
        }
        return this.mPathID;
    }

    /**
     * Pops the lowest-cost node from the open heap and marks it closed so A* cannot
     * re-open already-expanded nodes and create parent pointer cycles.
     */
    private PathNode removeFromOpen() {
        PathNode pathNode = (PathNode) this.mOpen.removeFirst();
        if (pathNode != null) {
            pathNode.setOpen(false);
            pathNode.setClosed(true);
            pathNode.setHeap(-1);
        }
        return pathNode;
    }

    private boolean isWalkableForDiagonalCorner(IsometricTile cornerTile, boolean allowFences) {
        return cornerTile != null
                && !cornerTile.isOccupied()
                && (allowFences || !cornerTile.hasFence());
    }

    public Vector findPath(float f, float f2, float f3, float f4, boolean z, boolean z2) {
        this.mPath.removeAllElements();
        if (findPath(f, f2, f3, f4, this.mPath, z, z2)) {
            return this.mPath;
        }
        return null;
    }

    public boolean findPath(float f, float f2, float f3, float f4, Vector vector, boolean z, boolean z2) {
        int column;
        int row;
        IsometricTile tile;
        PathNode tileAt = this.mScene.getTileAt(f, f2);
        PathNode tileAt2 = this.mScene.getTileAt(f3, f4);
        if (tileAt == tileAt2) {
            return true;
        }
        if (tileAt == null || tileAt2 == null || tileAt2.isOccupied()) {
            return false;
        }
        this.mOpen.removeAll(false);
        nextPathID();
        tileAt.setPathID(this.mPathID, false);
        tileAt2.setPathID(this.mPathID, false);
        addToOpen(tileAt, 0, calculateHeurestic(tileAt, tileAt2), null);
        int nodesSearched = 0;
        int maxNodes = Math.min(1000, this.mScene.getColumns() * this.mScene.getRows());
        while (!this.mOpen.isEmpty()) {
            if (++nodesSearched > maxNodes) {
                break;
            }
            PathNode pathNodeRemoveFromOpen = removeFromOpen();
            if (pathNodeRemoveFromOpen == null) {
                break;
            }
            if (pathNodeRemoveFromOpen.getColumn() == tileAt2.getColumn() && pathNodeRemoveFromOpen.getRow() == tileAt2.getRow()) {
                int maxSteps = this.mScene.getColumns() * this.mScene.getRows();
                for (PathNode parent = pathNodeRemoveFromOpen; parent != null && maxSteps-- > 0; parent = parent.getParent()) {
                    if (parent == tileAt) {
                        break;
                    }
                    if (parent != tileAt2) {
                        vector.addElement(parent);
                    }
                }
                return true;
            }
            int currCol = pathNodeRemoveFromOpen.getColumn();
            int currRow = pathNodeRemoveFromOpen.getRow();
            for (int i2 = -1; i2 < 2; i2++) {
                for (int i4 = -1; i4 < 2; i4++) {
                    if ((i2 != 0 || i4 != 0) && (tile = this.mScene.getTile((column = currCol + i2), (row = currRow + i4))) != null) {
                        tile.setPathID(this.mPathID, false);
                        // Prevent diagonal corner-cutting across occupied tiles or blocking fences.
                        if (i2 != 0 && i4 != 0) {
                            if (!isWalkableForDiagonalCorner(this.mScene.getTile(column, currRow), z)
                                    || !isWalkableForDiagonalCorner(this.mScene.getTile(currCol, row), z)) {
                                continue;
                            }
                        }
                        boolean allowZombieOnTile = z2 || tile == tileAt2 || !tile.hasZombie();
                        if (!tile.isOccupied() && !tile.isClosed() && (z || !tile.hasFence()) && allowZombieOnTile) {
                            short stepCost = (column == currCol || row == currRow) ? (short) VERTICAL_COST : (short) DIAGONAL_COST;
                            short newG = (short) (stepCost + pathNodeRemoveFromOpen.getG());
                            if (tile.isOpen()) {
                                if (tile.getG() > newG) {
                                    tile.setCost(newG, tile.getH());
                                    tile.setParent(pathNodeRemoveFromOpen);
                                    this.mOpen.percolateUp(tile);
                                }
                            } else {
                                // Pass cumulative G cost (parent.getG() + stepCost) rather than raw stepCost.
                                addToOpen(tile, newG, calculateHeurestic(tile, tileAt2), pathNodeRemoveFromOpen);
                            }
                        }
                    }
                }
            }
        }
        return false;
    }

    public int getPathID() {
        return this.mPathID;
    }

    public short getAccessiblePathID() {
        return this.mAccessiblePathID;
    }

    private short nextAccessiblePathID() {
        this.mAccessiblePathID = (short) (this.mAccessiblePathID + 1);
        if (this.mAccessiblePathID == 0) {
            this.mAccessiblePathID = 1;
        }
        return this.mAccessiblePathID;
    }

    public void updateAccessibleNodes() {
        IsometricTile tile;
        nextAccessiblePathID();
        this.mAccessible.removeAllElements();
        for (int i = 0; i < this.mScene.getColumns(); i++) {
            IsometricTile tile2 = this.mScene.getTile(i, 0);
            tile2.setAccessiblePathID(this.mAccessiblePathID);
            tile2.setAccessible((tile2.hasFence() || tile2.isOccupied()) ? false : true);
            if (tile2.isAccessible()) {
                this.mAccessible.addElement(tile2);
            }
            IsometricTile tile3 = this.mScene.getTile(i, this.mScene.getRows() - 1);
            tile3.setAccessiblePathID(this.mAccessiblePathID);
            tile3.setAccessible((tile3.hasFence() || tile3.isOccupied()) ? false : true);
            if (tile3.isAccessible()) {
                this.mAccessible.addElement(tile3);
            }
        }
        for (int i2 = 0; i2 < this.mScene.getRows(); i2++) {
            IsometricTile tile4 = this.mScene.getTile(0, i2);
            tile4.setAccessiblePathID(this.mAccessiblePathID);
            tile4.setAccessible((tile4.hasFence() || tile4.isOccupied()) ? false : true);
            if (tile4.isAccessible()) {
                this.mAccessible.addElement(tile4);
            }
            IsometricTile tile5 = this.mScene.getTile(this.mScene.getColumns() - 1, i2);
            tile5.setAccessiblePathID(this.mAccessiblePathID);
            tile5.setAccessible((tile5.hasFence() || tile5.isOccupied()) ? false : true);
            if (tile5.isAccessible()) {
                this.mAccessible.addElement(tile5);
            }
        }
        while (!this.mAccessible.isEmpty()) {
            IsometricTile isometricTile = (IsometricTile) this.mAccessible.lastElement();
            this.mAccessible.removeElementAt(this.mAccessible.size() - 1);
            int column = isometricTile.getColumn();
            int row = isometricTile.getRow();
            int i3 = 0;
            while (i3 < 4) {
                if (i3 == 0) {
                    tile = this.mScene.getTile(column, row - 1);
                } else if (i3 == 1) {
                    tile = this.mScene.getTile(column, row + 1);
                } else if (i3 == 2) {
                    tile = this.mScene.getTile(column - 1, row);
                } else {
                    tile = i3 == 3 ? this.mScene.getTile(column + 1, row) : null;
                }
                if (tile != null && tile.getAccessiblePathID() != this.mAccessiblePathID) {
                    tile.setAccessiblePathID(this.mAccessiblePathID);
                    boolean z = (tile.hasFence() || tile.isOccupied()) ? false : true;
                    tile.setAccessible(z);
                    if (z) {
                        this.mAccessible.addElement(tile);
                    }
                }
                i3++;
            }
        }
    }
}
