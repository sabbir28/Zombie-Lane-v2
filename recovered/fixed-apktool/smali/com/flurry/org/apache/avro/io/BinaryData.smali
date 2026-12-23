.class public Lcom/flurry/org/apache/avro/io/BinaryData;
.super Ljava/lang/Object;
.source "BinaryData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/apache/avro/io/BinaryData$3;,
        Lcom/flurry/org/apache/avro/io/BinaryData$HashData;,
        Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;
    }
.end annotation


# static fields
.field private static final DECODERS:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal",
            "<",
            "Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;",
            ">;"
        }
    .end annotation
.end field

.field private static final HASH_DATA:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal",
            "<",
            "Lcom/flurry/org/apache/avro/io/BinaryData$HashData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/flurry/org/apache/avro/io/BinaryData$1;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/io/BinaryData$1;-><init>()V

    sput-object v0, Lcom/flurry/org/apache/avro/io/BinaryData;->DECODERS:Ljava/lang/ThreadLocal;

    new-instance v0, Lcom/flurry/org/apache/avro/io/BinaryData$2;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/io/BinaryData$2;-><init>()V

    sput-object v0, Lcom/flurry/org/apache/avro/io/BinaryData;->HASH_DATA:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static compare(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;Lcom/flurry/org/apache/avro/Schema;)I
    .locals 36
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$000(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v14

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$100(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v15

    sget-object v2, Lcom/flurry/org/apache/avro/io/BinaryData$3;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual/range {p1 .. p1}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v3

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_0

    new-instance v2, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v3, "Unexpected schema to compare!"

    invoke-direct {v2, v3}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    :pswitch_0
    invoke-virtual/range {p1 .. p1}, Lcom/flurry/org/apache/avro/Schema;->getFields()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v23

    :cond_0
    :goto_0
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual/range {v20 .. v20}, Lcom/flurry/org/apache/avro/Schema$Field;->order()Lcom/flurry/org/apache/avro/Schema$Field$Order;

    move-result-object v2

    sget-object v3, Lcom/flurry/org/apache/avro/Schema$Field$Order;->IGNORE:Lcom/flurry/org/apache/avro/Schema$Field$Order;

    if-ne v2, v3, :cond_1

    invoke-virtual/range {v20 .. v20}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v2

    invoke-static {v2, v14}, Lcom/flurry/org/apache/avro/generic/GenericDatumReader;->skip(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/io/Decoder;)V

    invoke-virtual/range {v20 .. v20}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v2

    invoke-static {v2, v15}, Lcom/flurry/org/apache/avro/generic/GenericDatumReader;->skip(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/io/Decoder;)V

    goto :goto_0

    :cond_1
    invoke-virtual/range {v20 .. v20}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v2

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->compare(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v13

    if-eqz v13, :cond_0

    invoke-virtual/range {v20 .. v20}, Lcom/flurry/org/apache/avro/Schema$Field;->order()Lcom/flurry/org/apache/avro/Schema$Field$Order;

    move-result-object v2

    sget-object v3, Lcom/flurry/org/apache/avro/Schema$Field$Order;->DESCENDING:Lcom/flurry/org/apache/avro/Schema$Field$Order;

    if-eq v2, v3, :cond_2

    :goto_1
    move v2, v13

    :goto_2
    return v2

    :cond_2
    neg-int v13, v13

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    goto :goto_2

    :pswitch_1
    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v24

    invoke-virtual {v15}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v25

    move/from16 v0, v24

    move/from16 v1, v25

    if-ne v0, v1, :cond_4

    const/4 v2, 0x0

    goto :goto_2

    :cond_4
    move/from16 v0, v24

    move/from16 v1, v25

    if-le v0, v1, :cond_5

    const/4 v2, 0x1

    goto :goto_2

    :cond_5
    const/4 v2, -0x1

    goto :goto_2

    :pswitch_2
    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    move-result-wide v28

    invoke-virtual {v15}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    move-result-wide v30

    cmp-long v2, v28, v30

    if-nez v2, :cond_6

    const/4 v2, 0x0

    goto :goto_2

    :cond_6
    cmp-long v2, v28, v30

    if-lez v2, :cond_7

    const/4 v2, 0x1

    goto :goto_2

    :cond_7
    const/4 v2, -0x1

    goto :goto_2

    :pswitch_3
    const-wide/16 v21, 0x0

    const-wide/16 v32, 0x0

    const-wide/16 v34, 0x0

    const-wide/16 v28, 0x0

    const-wide/16 v30, 0x0

    :cond_8
    const-wide/16 v2, 0x0

    cmp-long v2, v32, v2

    if-nez v2, :cond_a

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    move-result-wide v32

    const-wide/16 v2, 0x0

    cmp-long v2, v32, v2

    if-gez v2, :cond_9

    move-wide/from16 v0, v32

    neg-long v0, v0

    move-wide/from16 v32, v0

    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    :cond_9
    add-long v28, v28, v32

    :cond_a
    const-wide/16 v2, 0x0

    cmp-long v2, v34, v2

    if-nez v2, :cond_c

    invoke-virtual {v15}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    move-result-wide v34

    const-wide/16 v2, 0x0

    cmp-long v2, v34, v2

    if-gez v2, :cond_b

    move-wide/from16 v0, v34

    neg-long v0, v0

    move-wide/from16 v34, v0

    invoke-virtual {v15}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    :cond_b
    add-long v30, v30, v34

    :cond_c
    const-wide/16 v2, 0x0

    cmp-long v2, v32, v2

    if-eqz v2, :cond_d

    const-wide/16 v2, 0x0

    cmp-long v2, v34, v2

    if-nez v2, :cond_10

    :cond_d
    cmp-long v2, v28, v30

    if-nez v2, :cond_e

    const/4 v2, 0x0

    goto/16 :goto_2

    :cond_e
    cmp-long v2, v28, v30

    if-lez v2, :cond_f

    const/4 v2, 0x1

    goto/16 :goto_2

    :cond_f
    const/4 v2, -0x1

    goto/16 :goto_2

    :cond_10
    invoke-static/range {v28 .. v31}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v26

    :goto_3
    cmp-long v2, v21, v26

    if-gez v2, :cond_8

    invoke-virtual/range {p1 .. p1}, Lcom/flurry/org/apache/avro/Schema;->getElementType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v2

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->compare(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v13

    if-eqz v13, :cond_11

    move v2, v13

    goto/16 :goto_2

    :cond_11
    const-wide/16 v2, 0x1

    add-long v21, v21, v2

    const-wide/16 v2, 0x1

    sub-long v32, v32, v2

    const-wide/16 v2, 0x1

    sub-long v34, v34, v2

    goto :goto_3

    :pswitch_4
    new-instance v2, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v3, "Can\'t compare maps!"

    invoke-direct {v2, v3}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    :pswitch_5
    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v24

    invoke-virtual {v15}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v25

    move/from16 v0, v24

    move/from16 v1, v25

    if-ne v0, v1, :cond_12

    invoke-virtual/range {p1 .. p1}, Lcom/flurry/org/apache/avro/Schema;->getTypes()Ljava/util/List;

    move-result-object v2

    move/from16 v0, v24

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/flurry/org/apache/avro/Schema;

    move-object/from16 v0, p0

    invoke-static {v0, v2}, Lcom/flurry/org/apache/avro/io/BinaryData;->compare(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v2

    goto/16 :goto_2

    :cond_12
    sub-int v2, v24, v25

    goto/16 :goto_2

    :pswitch_6
    invoke-virtual/range {p1 .. p1}, Lcom/flurry/org/apache/avro/Schema;->getFixedSize()I

    move-result v4

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$200(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getBuf()[B

    move-result-object v2

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$200(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v3

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v3

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$300(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v5

    invoke-virtual {v5}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getBuf()[B

    move-result-object v5

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$300(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v6

    invoke-virtual {v6}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v6

    move v7, v4

    invoke-static/range {v2 .. v7}, Lcom/flurry/org/apache/avro/io/BinaryData;->compareBytes([BII[BII)I

    move-result v13

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$000(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v2

    invoke-virtual {v2, v4}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->skipFixed(I)V

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$100(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v2

    invoke-virtual {v2, v4}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->skipFixed(I)V

    move v2, v13

    goto/16 :goto_2

    :pswitch_7
    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v7

    invoke-virtual {v15}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v10

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$200(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getBuf()[B

    move-result-object v5

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$200(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v6

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$300(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getBuf()[B

    move-result-object v8

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$300(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v9

    invoke-static/range {v5 .. v10}, Lcom/flurry/org/apache/avro/io/BinaryData;->compareBytes([BII[BII)I

    move-result v13

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$000(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v2

    invoke-virtual {v2, v7}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->skipFixed(I)V

    invoke-static/range {p0 .. p0}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->access$100(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v2

    invoke-virtual {v2, v10}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->skipFixed(I)V

    move v2, v13

    goto/16 :goto_2

    :pswitch_8
    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readFloat()F

    move-result v16

    invoke-virtual {v15}, Lcom/flurry/org/apache/avro/io/Decoder;->readFloat()F

    move-result v18

    cmpl-float v2, v16, v18

    if-nez v2, :cond_13

    const/4 v2, 0x0

    goto/16 :goto_2

    :cond_13
    cmpl-float v2, v16, v18

    if-lez v2, :cond_14

    const/4 v2, 0x1

    goto/16 :goto_2

    :cond_14
    const/4 v2, -0x1

    goto/16 :goto_2

    :pswitch_9
    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readDouble()D

    move-result-wide v16

    invoke-virtual {v15}, Lcom/flurry/org/apache/avro/io/Decoder;->readDouble()D

    move-result-wide v18

    cmpl-double v2, v16, v18

    if-nez v2, :cond_15

    const/4 v2, 0x0

    goto/16 :goto_2

    :cond_15
    cmpl-double v2, v16, v18

    if-lez v2, :cond_16

    const/4 v2, 0x1

    goto/16 :goto_2

    :cond_16
    const/4 v2, -0x1

    goto/16 :goto_2

    :pswitch_a
    invoke-virtual {v14}, Lcom/flurry/org/apache/avro/io/Decoder;->readBoolean()Z

    move-result v11

    invoke-virtual {v15}, Lcom/flurry/org/apache/avro/io/Decoder;->readBoolean()Z

    move-result v12

    if-ne v11, v12, :cond_17

    const/4 v2, 0x0

    goto/16 :goto_2

    :cond_17
    if-eqz v11, :cond_18

    const/4 v2, 0x1

    goto/16 :goto_2

    :cond_18
    const/4 v2, -0x1

    goto/16 :goto_2

    :pswitch_b
    const/4 v2, 0x0

    goto/16 :goto_2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
    .end packed-switch
.end method

.method public static compare([BII[BIILcom/flurry/org/apache/avro/Schema;)I
    .locals 8

    sget-object v1, Lcom/flurry/org/apache/avro/io/BinaryData;->DECODERS:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;->set([BII[BII)V

    :try_start_0
    invoke-static {v0, p6}, Lcom/flurry/org/apache/avro/io/BinaryData;->compare(Lcom/flurry/org/apache/avro/io/BinaryData$Decoders;Lcom/flurry/org/apache/avro/Schema;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    return v1

    :catch_0
    move-exception v7

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v1, v7}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static compare([BI[BILcom/flurry/org/apache/avro/Schema;)I
    .locals 7

    array-length v0, p0

    sub-int v2, v0, p1

    array-length v0, p2

    sub-int v5, v0, p3

    move-object v0, p0

    move v1, p1

    move-object v3, p2

    move v4, p3

    move-object v6, p4

    invoke-static/range {v0 .. v6}, Lcom/flurry/org/apache/avro/io/BinaryData;->compare([BII[BIILcom/flurry/org/apache/avro/Schema;)I

    move-result v0

    return v0
.end method

.method public static compareBytes([BII[BII)I
    .locals 7

    add-int v2, p1, p2

    add-int v3, p4, p5

    move v4, p1

    move v5, p4

    :goto_0
    if-ge v4, v2, :cond_1

    if-ge v5, v3, :cond_1

    aget-byte v6, p0, v4

    and-int/lit16 v0, v6, 0xff

    aget-byte v6, p3, v5

    and-int/lit16 v1, v6, 0xff

    if-eq v0, v1, :cond_0

    sub-int v6, v0, v1

    :goto_1
    return v6

    :cond_0
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    sub-int v6, p2, p5

    goto :goto_1
.end method

.method public static encodeBoolean(Z[BI)I
    .locals 2

    const/4 v1, 0x1

    if-eqz p0, :cond_0

    move v0, v1

    :goto_0
    aput-byte v0, p1, p2

    return v1

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static encodeDouble(D[BI)I
    .locals 8

    const-wide/16 v6, -0x1

    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    and-long v4, v0, v6

    long-to-int v2, v4

    const/16 v4, 0x20

    ushr-long v4, v0, v4

    and-long/2addr v4, v6

    long-to-int v3, v4

    and-int/lit16 v4, v2, 0xff

    int-to-byte v4, v4

    aput-byte v4, p2, p3

    add-int/lit8 v4, p3, 0x4

    and-int/lit16 v5, v3, 0xff

    int-to-byte v5, v5

    aput-byte v5, p2, v4

    add-int/lit8 v4, p3, 0x5

    ushr-int/lit8 v5, v3, 0x8

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, p2, v4

    add-int/lit8 v4, p3, 0x1

    ushr-int/lit8 v5, v2, 0x8

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, p2, v4

    add-int/lit8 v4, p3, 0x2

    ushr-int/lit8 v5, v2, 0x10

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, p2, v4

    add-int/lit8 v4, p3, 0x6

    ushr-int/lit8 v5, v3, 0x10

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, p2, v4

    add-int/lit8 v4, p3, 0x7

    ushr-int/lit8 v5, v3, 0x18

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, p2, v4

    add-int/lit8 v4, p3, 0x3

    ushr-int/lit8 v5, v2, 0x18

    and-int/lit16 v5, v5, 0xff

    int-to-byte v5, v5

    aput-byte v5, p2, v4

    const/16 v4, 0x8

    return v4
.end method

.method public static encodeFloat(F[BI)I
    .locals 5

    const/4 v1, 0x1

    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    and-int/lit16 v3, v0, 0xff

    int-to-byte v3, v3

    aput-byte v3, p1, p2

    add-int/lit8 v2, v1, 0x1

    add-int v3, p2, v1

    ushr-int/lit8 v4, v0, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, p1, v3

    add-int/lit8 v1, v2, 0x1

    add-int/lit8 v3, p2, 0x2

    ushr-int/lit8 v4, v0, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, p1, v3

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v3, p2, 0x3

    ushr-int/lit8 v4, v0, 0x18

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, p1, v3

    const/4 v3, 0x4

    return v3
.end method

.method public static encodeInt(I[BI)I
    .locals 5

    const/16 v4, 0x7f

    shl-int/lit8 v2, p0, 0x1

    shr-int/lit8 v3, p0, 0x1f

    xor-int p0, v2, v3

    move v1, p2

    and-int/lit8 v2, p0, -0x80

    if-eqz v2, :cond_0

    add-int/lit8 v0, p2, 0x1

    or-int/lit16 v2, p0, 0x80

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, p1, p2

    ushr-int/lit8 p0, p0, 0x7

    if-le p0, v4, :cond_1

    add-int/lit8 p2, v0, 0x1

    or-int/lit16 v2, p0, 0x80

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, p1, v0

    ushr-int/lit8 p0, p0, 0x7

    if-le p0, v4, :cond_0

    add-int/lit8 v0, p2, 0x1

    or-int/lit16 v2, p0, 0x80

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, p1, p2

    ushr-int/lit8 p0, p0, 0x7

    if-le p0, v4, :cond_1

    add-int/lit8 p2, v0, 0x1

    or-int/lit16 v2, p0, 0x80

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, p1, v0

    ushr-int/lit8 p0, p0, 0x7

    :cond_0
    :goto_0
    add-int/lit8 v0, p2, 0x1

    int-to-byte v2, p0

    aput-byte v2, p1, p2

    sub-int v2, v0, v1

    return v2

    :cond_1
    move p2, v0

    goto :goto_0
.end method

.method public static encodeLong(J[BI)I
    .locals 6

    const/4 v2, 0x1

    shl-long v2, p0, v2

    const/16 v4, 0x3f

    shr-long v4, p0, v4

    xor-long p0, v2, v4

    move v1, p3

    const-wide/16 v2, -0x80

    and-long/2addr v2, p0

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_0

    add-int/lit8 v0, p3, 0x1

    const-wide/16 v2, 0x80

    or-long/2addr v2, p0

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, p2, p3

    const/4 v2, 0x7

    ushr-long/2addr p0, v2

    const-wide/16 v2, 0x7f

    cmp-long v2, p0, v2

    if-lez v2, :cond_1

    add-int/lit8 p3, v0, 0x1

    const-wide/16 v2, 0x80

    or-long/2addr v2, p0

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, p2, v0

    const/4 v2, 0x7

    ushr-long/2addr p0, v2

    const-wide/16 v2, 0x7f

    cmp-long v2, p0, v2

    if-lez v2, :cond_0

    add-int/lit8 v0, p3, 0x1

    const-wide/16 v2, 0x80

    or-long/2addr v2, p0

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, p2, p3

    const/4 v2, 0x7

    ushr-long/2addr p0, v2

    const-wide/16 v2, 0x7f

    cmp-long v2, p0, v2

    if-lez v2, :cond_1

    add-int/lit8 p3, v0, 0x1

    const-wide/16 v2, 0x80

    or-long/2addr v2, p0

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, p2, v0

    const/4 v2, 0x7

    ushr-long/2addr p0, v2

    const-wide/16 v2, 0x7f

    cmp-long v2, p0, v2

    if-lez v2, :cond_0

    add-int/lit8 v0, p3, 0x1

    const-wide/16 v2, 0x80

    or-long/2addr v2, p0

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, p2, p3

    const/4 v2, 0x7

    ushr-long/2addr p0, v2

    const-wide/16 v2, 0x7f

    cmp-long v2, p0, v2

    if-lez v2, :cond_1

    add-int/lit8 p3, v0, 0x1

    const-wide/16 v2, 0x80

    or-long/2addr v2, p0

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, p2, v0

    const/4 v2, 0x7

    ushr-long/2addr p0, v2

    const-wide/16 v2, 0x7f

    cmp-long v2, p0, v2

    if-lez v2, :cond_0

    add-int/lit8 v0, p3, 0x1

    const-wide/16 v2, 0x80

    or-long/2addr v2, p0

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, p2, p3

    const/4 v2, 0x7

    ushr-long/2addr p0, v2

    const-wide/16 v2, 0x7f

    cmp-long v2, p0, v2

    if-lez v2, :cond_1

    add-int/lit8 p3, v0, 0x1

    const-wide/16 v2, 0x80

    or-long/2addr v2, p0

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, p2, v0

    const/4 v2, 0x7

    ushr-long/2addr p0, v2

    const-wide/16 v2, 0x7f

    cmp-long v2, p0, v2

    if-lez v2, :cond_0

    add-int/lit8 v0, p3, 0x1

    const-wide/16 v2, 0x80

    or-long/2addr v2, p0

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, p2, p3

    const/4 v2, 0x7

    ushr-long/2addr p0, v2

    move p3, v0

    :cond_0
    :goto_0
    add-int/lit8 v0, p3, 0x1

    long-to-int v2, p0

    int-to-byte v2, v2

    aput-byte v2, p2, p3

    sub-int v2, v0, v1

    return v2

    :cond_1
    move p3, v0

    goto :goto_0
.end method

.method private static hashBytes(ILcom/flurry/org/apache/avro/io/BinaryData$HashData;IZ)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move v2, p0

    invoke-static {p1}, Lcom/flurry/org/apache/avro/io/BinaryData$HashData;->access$500(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v5

    invoke-virtual {v5}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getBuf()[B

    move-result-object v0

    invoke-static {p1}, Lcom/flurry/org/apache/avro/io/BinaryData$HashData;->access$500(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;)Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;

    move-result-object v5

    invoke-virtual {v5}, Lcom/flurry/org/apache/avro/io/BinaryDecoder$BufferAccessor;->getPos()I

    move-result v4

    add-int v1, v4, p2

    if-eqz p3, :cond_0

    add-int/lit8 v3, v1, -0x1

    :goto_0
    if-lt v3, v4, :cond_1

    mul-int/lit8 v5, v2, 0x1f

    aget-byte v6, v0, v3

    add-int v2, v5, v6

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_0
    move v3, v4

    :goto_1
    if-ge v3, v1, :cond_1

    mul-int/lit8 v5, v2, 0x1f

    aget-byte v6, v0, v3

    add-int v2, v5, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    invoke-static {p1}, Lcom/flurry/org/apache/avro/io/BinaryData$HashData;->access$400(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v5

    invoke-virtual {v5, p2}, Lcom/flurry/org/apache/avro/io/BinaryDecoder;->skipFixed(I)V

    return v2
.end method

.method private static hashCode(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;Lcom/flurry/org/apache/avro/Schema;)I
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v12, 0x20

    const/4 v11, 0x1

    const/4 v3, 0x0

    invoke-static {p0}, Lcom/flurry/org/apache/avro/io/BinaryData$HashData;->access$400(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;)Lcom/flurry/org/apache/avro/io/BinaryDecoder;

    move-result-object v0

    sget-object v9, Lcom/flurry/org/apache/avro/io/BinaryData$3;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v10

    invoke-virtual {v10}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v10

    aget v9, v9, v10

    packed-switch v9, :pswitch_data_0

    new-instance v9, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v10, "Unexpected schema to hashCode!"

    invoke-direct {v9, v10}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v9

    :pswitch_0
    const/4 v3, 0x1

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFields()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/Schema$Field;->order()Lcom/flurry/org/apache/avro/Schema$Field$Order;

    move-result-object v9

    sget-object v10, Lcom/flurry/org/apache/avro/Schema$Field$Order;->IGNORE:Lcom/flurry/org/apache/avro/Schema$Field$Order;

    if-ne v9, v10, :cond_0

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v9

    invoke-static {v9, v0}, Lcom/flurry/org/apache/avro/generic/GenericDatumReader;->skip(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/io/Decoder;)V

    goto :goto_0

    :cond_0
    mul-int/lit8 v9, v3, 0x1f

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v10

    invoke-static {p0, v10}, Lcom/flurry/org/apache/avro/io/BinaryData;->hashCode(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v10

    add-int v3, v9, v10

    goto :goto_0

    :pswitch_1
    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v3

    :cond_1
    :goto_1
    :pswitch_2
    return v3

    :pswitch_3
    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readFloat()F

    move-result v9

    invoke-static {v9}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    goto :goto_1

    :pswitch_4
    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readLong()J

    move-result-wide v7

    ushr-long v9, v7, v12

    xor-long/2addr v9, v7

    long-to-int v3, v9

    goto :goto_1

    :pswitch_5
    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readDouble()D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v7

    ushr-long v9, v7, v12

    xor-long/2addr v9, v7

    long-to-int v3, v9

    goto :goto_1

    :pswitch_6
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getElementType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readArrayStart()J

    move-result-wide v7

    :goto_2
    const-wide/16 v9, 0x0

    cmp-long v9, v7, v9

    if-eqz v9, :cond_1

    const-wide/16 v4, 0x0

    :goto_3
    cmp-long v9, v4, v7

    if-gez v9, :cond_2

    mul-int/lit8 v9, v3, 0x1f

    invoke-static {p0, v1}, Lcom/flurry/org/apache/avro/io/BinaryData;->hashCode(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v10

    add-int v3, v9, v10

    const-wide/16 v9, 0x1

    add-long/2addr v4, v9

    goto :goto_3

    :cond_2
    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->arrayNext()J

    move-result-wide v7

    goto :goto_2

    :pswitch_7
    new-instance v9, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v10, "Can\'t hashCode maps!"

    invoke-direct {v9, v10}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v9

    :pswitch_8
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getTypes()Ljava/util/List;

    move-result-object v9

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v10

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/flurry/org/apache/avro/Schema;

    invoke-static {p0, v9}, Lcom/flurry/org/apache/avro/io/BinaryData;->hashCode(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v3

    goto :goto_1

    :pswitch_9
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFixedSize()I

    move-result v9

    invoke-static {v11, p0, v9, v3}, Lcom/flurry/org/apache/avro/io/BinaryData;->hashBytes(ILcom/flurry/org/apache/avro/io/BinaryData$HashData;IZ)I

    move-result v3

    goto :goto_1

    :pswitch_a
    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v9

    invoke-static {v3, p0, v9, v3}, Lcom/flurry/org/apache/avro/io/BinaryData;->hashBytes(ILcom/flurry/org/apache/avro/io/BinaryData$HashData;IZ)I

    move-result v3

    goto :goto_1

    :pswitch_b
    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readInt()I

    move-result v9

    invoke-static {v11, p0, v9, v11}, Lcom/flurry/org/apache/avro/io/BinaryData;->hashBytes(ILcom/flurry/org/apache/avro/io/BinaryData$HashData;IZ)I

    move-result v3

    goto :goto_1

    :pswitch_c
    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/io/Decoder;->readBoolean()Z

    move-result v9

    if-eqz v9, :cond_3

    const/16 v9, 0x4cf

    :goto_4
    move v3, v9

    goto/16 :goto_1

    :cond_3
    const/16 v9, 0x4d5

    goto :goto_4

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_4
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_3
        :pswitch_5
        :pswitch_c
        :pswitch_2
    .end packed-switch
.end method

.method public static hashCode([BIILcom/flurry/org/apache/avro/Schema;)I
    .locals 3

    sget-object v2, Lcom/flurry/org/apache/avro/io/BinaryData;->HASH_DATA:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/io/BinaryData$HashData;

    invoke-virtual {v0, p0, p1, p2}, Lcom/flurry/org/apache/avro/io/BinaryData$HashData;->set([BII)V

    :try_start_0
    invoke-static {v0, p3}, Lcom/flurry/org/apache/avro/io/BinaryData;->hashCode(Lcom/flurry/org/apache/avro/io/BinaryData$HashData;Lcom/flurry/org/apache/avro/Schema;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    return v2

    :catch_0
    move-exception v1

    new-instance v2, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v2, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method public static skipLong([BI)I
    .locals 4

    move v1, p1

    add-int/lit8 v2, v1, 0x1

    aget-byte v0, p0, v1

    :goto_0
    and-int/lit16 v3, v0, 0x80

    if-eqz v3, :cond_0

    add-int/lit8 v1, v2, 0x1

    aget-byte v0, p0, v2

    move v2, v1

    goto :goto_0

    :cond_0
    return v2
.end method
