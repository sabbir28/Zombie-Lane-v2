.class public Lcom/flurry/org/apache/avro/generic/GenericData;
.super Ljava/lang/Object;
.source "GenericData.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/apache/avro/generic/GenericData$1;,
        Lcom/flurry/org/apache/avro/generic/GenericData$EnumSymbol;,
        Lcom/flurry/org/apache/avro/generic/GenericData$Fixed;,
        Lcom/flurry/org/apache/avro/generic/GenericData$Array;,
        Lcom/flurry/org/apache/avro/generic/GenericData$Record;,
        Lcom/flurry/org/apache/avro/generic/GenericData$StringType;
    }
.end annotation


# static fields
.field private static final INSTANCE:Lcom/flurry/org/apache/avro/generic/GenericData;

.field private static final STRINGS:Lcom/flurry/org/apache/avro/Schema;

.field protected static final STRING_PROP:Ljava/lang/String; = "avro.java.string"

.field protected static final STRING_TYPE_STRING:Ljava/lang/String; = "String"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/flurry/org/apache/avro/generic/GenericData;

    invoke-direct {v0}, Lcom/flurry/org/apache/avro/generic/GenericData;-><init>()V

    sput-object v0, Lcom/flurry/org/apache/avro/generic/GenericData;->INSTANCE:Lcom/flurry/org/apache/avro/generic/GenericData;

    sget-object v0, Lcom/flurry/org/apache/avro/Schema$Type;->STRING:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-static {v0}, Lcom/flurry/org/apache/avro/Schema;->create(Lcom/flurry/org/apache/avro/Schema$Type;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    sput-object v0, Lcom/flurry/org/apache/avro/generic/GenericData;->STRINGS:Lcom/flurry/org/apache/avro/Schema;

    return-void
.end method

.method protected constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/flurry/org/apache/avro/generic/GenericData;
    .locals 1

    sget-object v0, Lcom/flurry/org/apache/avro/generic/GenericData;->INSTANCE:Lcom/flurry/org/apache/avro/generic/GenericData;

    return-object v0
.end method

.method public static get()Lcom/flurry/org/apache/avro/generic/GenericData;
    .locals 1

    sget-object v0, Lcom/flurry/org/apache/avro/generic/GenericData;->INSTANCE:Lcom/flurry/org/apache/avro/generic/GenericData;

    return-object v0
.end method

.method public static setStringType(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/generic/GenericData$StringType;)V
    .locals 2

    sget-object v0, Lcom/flurry/org/apache/avro/generic/GenericData$StringType;->String:Lcom/flurry/org/apache/avro/generic/GenericData$StringType;

    if-ne p1, v0, :cond_0

    const-string v0, "avro.java.string"

    const-string v1, "String"

    invoke-virtual {p0, v0, v1}, Lcom/flurry/org/apache/avro/Schema;->addProp(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private writeEscapedString(Ljava/lang/String;Ljava/lang/StringBuilder;)V
    .locals 5

    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_5

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    sparse-switch v0, :sswitch_data_0

    if-ltz v0, :cond_0

    const/16 v4, 0x1f

    if-le v0, v4, :cond_2

    :cond_0
    const/16 v4, 0x7f

    if-lt v0, v4, :cond_1

    const/16 v4, 0x9f

    if-le v0, v4, :cond_2

    :cond_1
    const/16 v4, 0x2000

    if-lt v0, v4, :cond_4

    const/16 v4, 0x20ff

    if-gt v0, v4, :cond_4

    :cond_2
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "\\u"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    :goto_1
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    rsub-int/lit8 v4, v4, 0x4

    if-ge v3, v4, :cond_3

    const/16 v4, 0x30

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :sswitch_0
    const-string v4, "\\\""

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :sswitch_1
    const-string v4, "\\\\"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :sswitch_2
    const-string v4, "\\b"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :sswitch_3
    const-string v4, "\\f"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :sswitch_4
    const-string v4, "\\n"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :sswitch_5
    const-string v4, "\\r"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :sswitch_6
    const-string v4, "\\t"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :sswitch_7
    const-string v4, "\\/"

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_4
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_5
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x8 -> :sswitch_2
        0x9 -> :sswitch_6
        0xa -> :sswitch_4
        0xc -> :sswitch_3
        0xd -> :sswitch_5
        0x22 -> :sswitch_0
        0x2f -> :sswitch_7
        0x5c -> :sswitch_1
    .end sparse-switch
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema;)I
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/flurry/org/apache/avro/generic/GenericData;->compare(Ljava/lang/Object;Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema;Z)I

    move-result v0

    return v0
.end method

.method protected compare(Ljava/lang/Object;Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema;Z)I
    .locals 22

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    if-ne v0, v1, :cond_0

    const/16 v19, 0x0

    :goto_0
    return v19

    :cond_0
    sget-object v19, Lcom/flurry/org/apache/avro/generic/GenericData$1;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual/range {p3 .. p3}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v20

    aget v19, v19, v20

    packed-switch v19, :pswitch_data_0

    :pswitch_0
    check-cast p1, Ljava/lang/Comparable;

    invoke-interface/range {p1 .. p2}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v19

    goto :goto_0

    :pswitch_1
    invoke-virtual/range {p3 .. p3}, Lcom/flurry/org/apache/avro/Schema;->getFields()Ljava/util/List;

    move-result-object v19

    invoke-interface/range {v19 .. v19}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_3

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {v11}, Lcom/flurry/org/apache/avro/Schema$Field;->order()Lcom/flurry/org/apache/avro/Schema$Field$Order;

    move-result-object v19

    sget-object v20, Lcom/flurry/org/apache/avro/Schema$Field$Order;->IGNORE:Lcom/flurry/org/apache/avro/Schema$Field$Order;

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    if-eq v0, v1, :cond_1

    invoke-virtual {v11}, Lcom/flurry/org/apache/avro/Schema$Field;->pos()I

    move-result v16

    invoke-virtual {v11}, Lcom/flurry/org/apache/avro/Schema$Field;->name()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v16

    invoke-virtual {v0, v1, v15, v2}, Lcom/flurry/org/apache/avro/generic/GenericData;->getField(Ljava/lang/Object;Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, v16

    invoke-virtual {v0, v1, v15, v2}, Lcom/flurry/org/apache/avro/generic/GenericData;->getField(Ljava/lang/Object;Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v20

    invoke-virtual {v11}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v21

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    move-object/from16 v2, v20

    move-object/from16 v3, v21

    move/from16 v4, p4

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/flurry/org/apache/avro/generic/GenericData;->compare(Ljava/lang/Object;Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema;Z)I

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v11}, Lcom/flurry/org/apache/avro/Schema$Field;->order()Lcom/flurry/org/apache/avro/Schema$Field$Order;

    move-result-object v19

    sget-object v20, Lcom/flurry/org/apache/avro/Schema$Field$Order;->DESCENDING:Lcom/flurry/org/apache/avro/Schema$Field$Order;

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    if-ne v0, v1, :cond_2

    neg-int v7, v7

    :cond_2
    move/from16 v19, v7

    goto :goto_0

    :cond_3
    const/16 v19, 0x0

    goto :goto_0

    :pswitch_2
    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v19

    move-object/from16 v0, p3

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/Schema;->getEnumOrdinal(Ljava/lang/String;)I

    move-result v19

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, p3

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/Schema;->getEnumOrdinal(Ljava/lang/String;)I

    move-result v20

    sub-int v19, v19, v20

    goto/16 :goto_0

    :pswitch_3
    move-object/from16 v5, p1

    check-cast v5, Ljava/util/Collection;

    move-object/from16 v6, p2

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v8

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v9

    invoke-virtual/range {p3 .. p3}, Lcom/flurry/org/apache/avro/Schema;->getElementType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v10

    :cond_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_5

    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    move-object/from16 v2, v20

    move/from16 v3, p4

    invoke-virtual {v0, v1, v2, v10, v3}, Lcom/flurry/org/apache/avro/generic/GenericData;->compare(Ljava/lang/Object;Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema;Z)I

    move-result v7

    if-eqz v7, :cond_4

    move/from16 v19, v7

    goto/16 :goto_0

    :cond_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_6

    const/16 v19, 0x1

    goto/16 :goto_0

    :cond_6
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_7

    const/16 v19, -0x1

    goto/16 :goto_0

    :cond_7
    const/16 v19, 0x0

    goto/16 :goto_0

    :pswitch_4
    if-eqz p4, :cond_9

    check-cast p1, Ljava/util/Map;

    invoke-interface/range {p1 .. p2}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_8

    const/16 v19, 0x0

    goto/16 :goto_0

    :cond_8
    const/16 v19, 0x1

    goto/16 :goto_0

    :cond_9
    new-instance v19, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v20, "Can\'t compare maps!"

    invoke-direct/range {v19 .. v20}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v19

    :pswitch_5
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p1

    invoke-virtual {v0, v1, v2}, Lcom/flurry/org/apache/avro/generic/GenericData;->resolveUnion(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)I

    move-result v13

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v2}, Lcom/flurry/org/apache/avro/generic/GenericData;->resolveUnion(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)I

    move-result v14

    if-ne v13, v14, :cond_a

    invoke-virtual/range {p3 .. p3}, Lcom/flurry/org/apache/avro/Schema;->getTypes()Ljava/util/List;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-interface {v0, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Lcom/flurry/org/apache/avro/Schema;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, v19

    move/from16 v4, p4

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/flurry/org/apache/avro/generic/GenericData;->compare(Ljava/lang/Object;Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema;Z)I

    move-result v19

    goto/16 :goto_0

    :cond_a
    sub-int v19, v13, v14

    goto/16 :goto_0

    :pswitch_6
    const/16 v19, 0x0

    goto/16 :goto_0

    :pswitch_7
    move-object/from16 v0, p1

    instance-of v0, v0, Lcom/flurry/org/apache/avro/util/Utf8;

    move/from16 v19, v0

    if-eqz v19, :cond_b

    check-cast p1, Lcom/flurry/org/apache/avro/util/Utf8;

    move-object/from16 v17, p1

    :goto_1
    move-object/from16 v0, p2

    instance-of v0, v0, Lcom/flurry/org/apache/avro/util/Utf8;

    move/from16 v19, v0

    if-eqz v19, :cond_c

    check-cast p2, Lcom/flurry/org/apache/avro/util/Utf8;

    move-object/from16 v18, p2

    :goto_2
    invoke-virtual/range {v17 .. v18}, Lcom/flurry/org/apache/avro/util/Utf8;->compareTo(Lcom/flurry/org/apache/avro/util/Utf8;)I

    move-result v19

    goto/16 :goto_0

    :cond_b
    new-instance v17, Lcom/flurry/org/apache/avro/util/Utf8;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v19

    move-object/from16 v0, v17

    move-object/from16 v1, v19

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/util/Utf8;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_c
    new-instance v18, Lcom/flurry/org/apache/avro/util/Utf8;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v19

    invoke-direct/range {v18 .. v19}, Lcom/flurry/org/apache/avro/util/Utf8;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_0
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_6
    .end packed-switch
.end method

.method public createDatumReader(Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/io/DatumReader;
    .locals 1

    new-instance v0, Lcom/flurry/org/apache/avro/generic/GenericDatumReader;

    invoke-direct {v0, p1, p1, p0}, Lcom/flurry/org/apache/avro/generic/GenericDatumReader;-><init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/generic/GenericData;)V

    return-object v0
.end method

.method public createFixed(Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema;)Ljava/lang/Object;
    .locals 2

    instance-of v0, p1, Lcom/flurry/org/apache/avro/generic/GenericFixed;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/flurry/org/apache/avro/generic/GenericFixed;

    invoke-interface {v0}, Lcom/flurry/org/apache/avro/generic/GenericFixed;->bytes()[B

    move-result-object v0

    array-length v0, v0

    invoke-virtual {p2}, Lcom/flurry/org/apache/avro/Schema;->getFixedSize()I

    move-result v1

    if-ne v0, v1, :cond_0

    :goto_0
    return-object p1

    :cond_0
    new-instance p1, Lcom/flurry/org/apache/avro/generic/GenericData$Fixed;

    invoke-direct {p1, p2}, Lcom/flurry/org/apache/avro/generic/GenericData$Fixed;-><init>(Lcom/flurry/org/apache/avro/Schema;)V

    goto :goto_0
.end method

.method public createFixed(Ljava/lang/Object;[BLcom/flurry/org/apache/avro/Schema;)Ljava/lang/Object;
    .locals 4

    const/4 v3, 0x0

    invoke-virtual {p0, p1, p3}, Lcom/flurry/org/apache/avro/generic/GenericData;->createFixed(Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/generic/GenericFixed;

    invoke-interface {v0}, Lcom/flurry/org/apache/avro/generic/GenericFixed;->bytes()[B

    move-result-object v1

    invoke-virtual {p3}, Lcom/flurry/org/apache/avro/Schema;->getFixedSize()I

    move-result v2

    invoke-static {p2, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method public deepCopy(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    if-nez p2, :cond_1

    const/16 p2, 0x0

    :cond_0
    :goto_0
    :pswitch_0
    return-object p2

    :cond_1
    sget-object v14, Lcom/flurry/org/apache/avro/generic/GenericData$1;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual/range {p1 .. p1}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v15

    invoke-virtual {v15}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v15

    aget v14, v14, v15

    packed-switch v14, :pswitch_data_0

    new-instance v14, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v16, "Deep copy failed for schema \""

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v0, p1

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, "\" and value \""

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-object/from16 v0, p2

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v16, "\""

    invoke-virtual/range {v15 .. v16}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v15}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v14

    :pswitch_1
    move-object/from16 v3, p2

    check-cast v3, Ljava/util/List;

    new-instance v2, Lcom/flurry/org/apache/avro/generic/GenericData$Array;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v14

    move-object/from16 v0, p1

    invoke-direct {v2, v14, v0}, Lcom/flurry/org/apache/avro/generic/GenericData$Array;-><init>(ILcom/flurry/org/apache/avro/Schema;)V

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    invoke-virtual/range {p1 .. p1}, Lcom/flurry/org/apache/avro/Schema;->getElementType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v14

    move-object/from16 v0, p0

    invoke-virtual {v0, v14, v11}, Lcom/flurry/org/apache/avro/generic/GenericData;->deepCopy(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    invoke-interface {v2, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    move-object/from16 p2, v2

    goto :goto_0

    :pswitch_2
    new-instance v2, Ljava/lang/Boolean;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14

    invoke-direct {v2, v14}, Ljava/lang/Boolean;-><init>(Z)V

    move-object/from16 p2, v2

    goto :goto_0

    :pswitch_3
    move-object/from16 v4, p2

    check-cast v4, Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v14

    new-array v5, v14, [B

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    invoke-static {v5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    goto/16 :goto_0

    :pswitch_4
    new-instance v2, Ljava/lang/Double;

    check-cast p2, Ljava/lang/Double;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v14

    invoke-direct {v2, v14, v15}, Ljava/lang/Double;-><init>(D)V

    move-object/from16 p2, v2

    goto/16 :goto_0

    :pswitch_5
    const/4 v14, 0x0

    check-cast p2, Lcom/flurry/org/apache/avro/generic/GenericFixed;

    invoke-interface/range {p2 .. p2}, Lcom/flurry/org/apache/avro/generic/GenericFixed;->bytes()[B

    move-result-object v15

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v14, v15, v1}, Lcom/flurry/org/apache/avro/generic/GenericData;->createFixed(Ljava/lang/Object;[BLcom/flurry/org/apache/avro/Schema;)Ljava/lang/Object;

    move-result-object p2

    goto/16 :goto_0

    :pswitch_6
    new-instance v2, Ljava/lang/Float;

    check-cast p2, Ljava/lang/Float;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Float;->floatValue()F

    move-result v14

    invoke-direct {v2, v14}, Ljava/lang/Float;-><init>(F)V

    move-object/from16 p2, v2

    goto/16 :goto_0

    :pswitch_7
    new-instance v2, Ljava/lang/Integer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    move-result v14

    invoke-direct {v2, v14}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 p2, v2

    goto/16 :goto_0

    :pswitch_8
    new-instance v2, Ljava/lang/Long;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    invoke-direct {v2, v14, v15}, Ljava/lang/Long;-><init>(J)V

    move-object/from16 p2, v2

    goto/16 :goto_0

    :pswitch_9
    move-object/from16 v10, p2

    check-cast v10, Ljava/util/Map;

    new-instance v9, Ljava/util/HashMap;

    invoke-interface {v10}, Ljava/util/Map;->size()I

    move-result v14

    invoke-direct {v9, v14}, Ljava/util/HashMap;-><init>(I)V

    invoke-interface {v10}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    sget-object v14, Lcom/flurry/org/apache/avro/generic/GenericData;->STRINGS:Lcom/flurry/org/apache/avro/Schema;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    move-object/from16 v0, p0

    invoke-virtual {v0, v14, v15}, Lcom/flurry/org/apache/avro/generic/GenericData;->deepCopy(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/CharSequence;

    check-cast v14, Ljava/lang/CharSequence;

    invoke-virtual/range {p1 .. p1}, Lcom/flurry/org/apache/avro/Schema;->getValueType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v15

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    invoke-virtual {v0, v15, v1}, Lcom/flurry/org/apache/avro/generic/GenericData;->deepCopy(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    invoke-interface {v9, v14, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_3
    move-object/from16 p2, v9

    goto/16 :goto_0

    :pswitch_a
    const/16 p2, 0x0

    goto/16 :goto_0

    :pswitch_b
    move-object/from16 v13, p2

    check-cast v13, Lcom/flurry/org/apache/avro/generic/IndexedRecord;

    const/4 v14, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0, v14, v1}, Lcom/flurry/org/apache/avro/generic/GenericData;->newRecord(Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/flurry/org/apache/avro/generic/IndexedRecord;

    invoke-virtual/range {p1 .. p1}, Lcom/flurry/org/apache/avro/Schema;->getFields()Ljava/util/List;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {v7}, Lcom/flurry/org/apache/avro/Schema$Field;->pos()I

    move-result v14

    invoke-virtual {v7}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v15

    invoke-virtual {v7}, Lcom/flurry/org/apache/avro/Schema$Field;->pos()I

    move-result v16

    move/from16 v0, v16

    invoke-interface {v13, v0}, Lcom/flurry/org/apache/avro/generic/IndexedRecord;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    invoke-virtual {v0, v15, v1}, Lcom/flurry/org/apache/avro/generic/GenericData;->deepCopy(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    invoke-interface {v12, v14, v15}, Lcom/flurry/org/apache/avro/generic/IndexedRecord;->put(ILjava/lang/Object;)V

    goto :goto_3

    :cond_4
    move-object/from16 p2, v12

    goto/16 :goto_0

    :pswitch_c
    move-object/from16 v0, p2

    instance-of v14, v0, Ljava/lang/String;

    if-nez v14, :cond_0

    move-object/from16 v0, p2

    instance-of v14, v0, Lcom/flurry/org/apache/avro/util/Utf8;

    if-eqz v14, :cond_5

    new-instance v2, Lcom/flurry/org/apache/avro/util/Utf8;

    check-cast p2, Lcom/flurry/org/apache/avro/util/Utf8;

    move-object/from16 v0, p2

    invoke-direct {v2, v0}, Lcom/flurry/org/apache/avro/util/Utf8;-><init>(Lcom/flurry/org/apache/avro/util/Utf8;)V

    move-object/from16 p2, v2

    goto/16 :goto_0

    :cond_5
    new-instance v2, Lcom/flurry/org/apache/avro/util/Utf8;

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v2, v14}, Lcom/flurry/org/apache/avro/util/Utf8;-><init>(Ljava/lang/String;)V

    move-object/from16 p2, v2

    goto/16 :goto_0

    :pswitch_d
    invoke-virtual/range {p1 .. p1}, Lcom/flurry/org/apache/avro/Schema;->getTypes()Ljava/util/List;

    move-result-object v14

    invoke-virtual/range {p0 .. p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->resolveUnion(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)I

    move-result v15

    invoke-interface {v14, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/flurry/org/apache/avro/Schema;

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v0, v14, v1}, Lcom/flurry/org/apache/avro/generic/GenericData;->deepCopy(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_b
        :pswitch_0
        :pswitch_1
        :pswitch_9
        :pswitch_d
        :pswitch_5
        :pswitch_c
        :pswitch_3
        :pswitch_7
        :pswitch_8
        :pswitch_6
        :pswitch_4
        :pswitch_2
        :pswitch_a
    .end packed-switch
.end method

.method protected getEnumSchema(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;
    .locals 1

    check-cast p1, Lcom/flurry/org/apache/avro/generic/GenericContainer;

    invoke-interface {p1}, Lcom/flurry/org/apache/avro/generic/GenericContainer;->getSchema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    return-object v0
.end method

.method public getField(Ljava/lang/Object;Ljava/lang/String;I)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lcom/flurry/org/apache/avro/generic/IndexedRecord;

    invoke-interface {p1, p3}, Lcom/flurry/org/apache/avro/generic/IndexedRecord;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method protected getField(Ljava/lang/Object;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0, p1, p2, p3}, Lcom/flurry/org/apache/avro/generic/GenericData;->getField(Ljava/lang/Object;Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method protected getFixedSchema(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;
    .locals 1

    check-cast p1, Lcom/flurry/org/apache/avro/generic/GenericContainer;

    invoke-interface {p1}, Lcom/flurry/org/apache/avro/generic/GenericContainer;->getSchema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    return-object v0
.end method

.method protected getRecordSchema(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;
    .locals 1

    check-cast p1, Lcom/flurry/org/apache/avro/generic/GenericContainer;

    invoke-interface {p1}, Lcom/flurry/org/apache/avro/generic/GenericContainer;->getSchema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    return-object v0
.end method

.method protected getRecordState(Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method protected getSchemaName(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3

    if-nez p1, :cond_0

    sget-object v0, Lcom/flurry/org/apache/avro/Schema$Type;->NULL:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->getName()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/generic/GenericData;->isRecord(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/generic/GenericData;->getRecordSchema(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/generic/GenericData;->isEnum(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/generic/GenericData;->getEnumSchema(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/generic/GenericData;->isArray(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/flurry/org/apache/avro/Schema$Type;->ARRAY:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_3
    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/generic/GenericData;->isMap(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lcom/flurry/org/apache/avro/Schema$Type;->MAP:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_4
    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/generic/GenericData;->isFixed(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/generic/GenericData;->getFixedSchema(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_5
    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/generic/GenericData;->isString(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    sget-object v0, Lcom/flurry/org/apache/avro/Schema$Type;->STRING:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_6
    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/generic/GenericData;->isBytes(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    sget-object v0, Lcom/flurry/org/apache/avro/Schema$Type;->BYTES:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_7
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_8

    sget-object v0, Lcom/flurry/org/apache/avro/Schema$Type;->INT:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_8
    instance-of v0, p1, Ljava/lang/Long;

    if-eqz v0, :cond_9

    sget-object v0, Lcom/flurry/org/apache/avro/Schema$Type;->LONG:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_9
    instance-of v0, p1, Ljava/lang/Float;

    if-eqz v0, :cond_a

    sget-object v0, Lcom/flurry/org/apache/avro/Schema$Type;->FLOAT:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->getName()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :cond_a
    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_b

    sget-object v0, Lcom/flurry/org/apache/avro/Schema$Type;->DOUBLE:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->getName()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :cond_b
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_c

    sget-object v0, Lcom/flurry/org/apache/avro/Schema$Type;->BOOLEAN:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Type;->getName()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    :cond_c
    new-instance v0, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown datum type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public hashCode(Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema;)I
    .locals 9

    const/4 v6, 0x0

    if-nez p1, :cond_1

    move v4, v6

    :cond_0
    :goto_0
    return v4

    :cond_1
    const/4 v4, 0x1

    sget-object v7, Lcom/flurry/org/apache/avro/generic/GenericData$1;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual {p2}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v8

    invoke-virtual {v8}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v8

    aget v7, v7, v8

    packed-switch v7, :pswitch_data_0

    :pswitch_0
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v4

    goto :goto_0

    :pswitch_1
    invoke-virtual {p2}, Lcom/flurry/org/apache/avro/Schema;->getFields()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/Schema$Field;->order()Lcom/flurry/org/apache/avro/Schema$Field$Order;

    move-result-object v6

    sget-object v7, Lcom/flurry/org/apache/avro/Schema$Field$Order;->IGNORE:Lcom/flurry/org/apache/avro/Schema$Field$Order;

    if-eq v6, v7, :cond_2

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/Schema$Field;->name()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/Schema$Field;->pos()I

    move-result v7

    invoke-virtual {p0, p1, v6, v7}, Lcom/flurry/org/apache/avro/generic/GenericData;->getField(Ljava/lang/Object;Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v7

    invoke-virtual {p0, v4, v6, v7}, Lcom/flurry/org/apache/avro/generic/GenericData;->hashCodeAdd(ILjava/lang/Object;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v4

    goto :goto_1

    :pswitch_2
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {p2}, Lcom/flurry/org/apache/avro/Schema;->getElementType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v4, v1, v2}, Lcom/flurry/org/apache/avro/generic/GenericData;->hashCodeAdd(ILjava/lang/Object;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v4

    goto :goto_2

    :pswitch_3
    invoke-virtual {p2}, Lcom/flurry/org/apache/avro/Schema;->getTypes()Ljava/util/List;

    move-result-object v6

    invoke-virtual {p0, p2, p1}, Lcom/flurry/org/apache/avro/generic/GenericData;->resolveUnion(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)I

    move-result v7

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {p0, p1, v6}, Lcom/flurry/org/apache/avro/generic/GenericData;->hashCode(Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v4

    goto :goto_0

    :pswitch_4
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Lcom/flurry/org/apache/avro/Schema;->getEnumOrdinal(Ljava/lang/String;)I

    move-result v4

    goto :goto_0

    :pswitch_5
    move v4, v6

    goto :goto_0

    :pswitch_6
    instance-of v6, p1, Lcom/flurry/org/apache/avro/util/Utf8;

    if-eqz v6, :cond_3

    :goto_3
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v4

    goto/16 :goto_0

    :cond_3
    new-instance v6, Lcom/flurry/org/apache/avro/util/Utf8;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lcom/flurry/org/apache/avro/util/Utf8;-><init>(Ljava/lang/String;)V

    move-object p1, v6

    goto :goto_3

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_4
        :pswitch_2
        :pswitch_0
        :pswitch_3
        :pswitch_0
        :pswitch_6
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_5
    .end packed-switch
.end method

.method protected hashCodeAdd(ILjava/lang/Object;Lcom/flurry/org/apache/avro/Schema;)I
    .locals 2

    mul-int/lit8 v0, p1, 0x1f

    invoke-virtual {p0, p2, p3}, Lcom/flurry/org/apache/avro/generic/GenericData;->hashCode(Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema;)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public induce(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;
    .locals 9

    const/4 v7, 0x0

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/generic/GenericData;->isRecord(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/generic/GenericData;->getRecordSchema(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v6

    :goto_0
    return-object v6

    :cond_0
    instance-of v6, p1, Ljava/util/Collection;

    if-eqz v6, :cond_5

    const/4 v1, 0x0

    move-object v6, p1

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v1, :cond_2

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/generic/GenericData;->induce(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v1

    goto :goto_1

    :cond_2
    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/generic/GenericData;->induce(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/flurry/org/apache/avro/Schema;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    new-instance v6, Lcom/flurry/org/apache/avro/AvroTypeException;

    const-string v7, "No mixed type arrays."

    invoke-direct {v6, v7}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v6

    :cond_3
    if-nez v1, :cond_4

    new-instance v6, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Empty array: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v6

    :cond_4
    invoke-static {v1}, Lcom/flurry/org/apache/avro/Schema;->createArray(Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v6

    goto :goto_0

    :cond_5
    instance-of v6, p1, Ljava/util/Map;

    if-eqz v6, :cond_a

    move-object v4, p1

    check-cast v4, Ljava/util/Map;

    const/4 v5, 0x0

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    if-nez v5, :cond_7

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/flurry/org/apache/avro/generic/GenericData;->induce(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v5

    goto :goto_2

    :cond_7
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/flurry/org/apache/avro/generic/GenericData;->induce(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/flurry/org/apache/avro/Schema;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    new-instance v6, Lcom/flurry/org/apache/avro/AvroTypeException;

    const-string v7, "No mixed type map values."

    invoke-direct {v6, v7}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v6

    :cond_8
    if-nez v5, :cond_9

    new-instance v6, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Empty map: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v6

    :cond_9
    invoke-static {v5}, Lcom/flurry/org/apache/avro/Schema;->createMap(Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v6

    goto/16 :goto_0

    :cond_a
    instance-of v6, p1, Lcom/flurry/org/apache/avro/generic/GenericFixed;

    if-eqz v6, :cond_b

    check-cast p1, Lcom/flurry/org/apache/avro/generic/GenericFixed;

    invoke-interface {p1}, Lcom/flurry/org/apache/avro/generic/GenericFixed;->bytes()[B

    move-result-object v6

    array-length v6, v6

    invoke-static {v7, v7, v7, v6}, Lcom/flurry/org/apache/avro/Schema;->createFixed(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v6

    goto/16 :goto_0

    :cond_b
    instance-of v6, p1, Ljava/lang/CharSequence;

    if-eqz v6, :cond_c

    sget-object v6, Lcom/flurry/org/apache/avro/Schema$Type;->STRING:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-static {v6}, Lcom/flurry/org/apache/avro/Schema;->create(Lcom/flurry/org/apache/avro/Schema$Type;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v6

    goto/16 :goto_0

    :cond_c
    instance-of v6, p1, Ljava/nio/ByteBuffer;

    if-eqz v6, :cond_d

    sget-object v6, Lcom/flurry/org/apache/avro/Schema$Type;->BYTES:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-static {v6}, Lcom/flurry/org/apache/avro/Schema;->create(Lcom/flurry/org/apache/avro/Schema$Type;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v6

    goto/16 :goto_0

    :cond_d
    instance-of v6, p1, Ljava/lang/Integer;

    if-eqz v6, :cond_e

    sget-object v6, Lcom/flurry/org/apache/avro/Schema$Type;->INT:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-static {v6}, Lcom/flurry/org/apache/avro/Schema;->create(Lcom/flurry/org/apache/avro/Schema$Type;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v6

    goto/16 :goto_0

    :cond_e
    instance-of v6, p1, Ljava/lang/Long;

    if-eqz v6, :cond_f

    sget-object v6, Lcom/flurry/org/apache/avro/Schema$Type;->LONG:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-static {v6}, Lcom/flurry/org/apache/avro/Schema;->create(Lcom/flurry/org/apache/avro/Schema$Type;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v6

    goto/16 :goto_0

    :cond_f
    instance-of v6, p1, Ljava/lang/Float;

    if-eqz v6, :cond_10

    sget-object v6, Lcom/flurry/org/apache/avro/Schema$Type;->FLOAT:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-static {v6}, Lcom/flurry/org/apache/avro/Schema;->create(Lcom/flurry/org/apache/avro/Schema$Type;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v6

    goto/16 :goto_0

    :cond_10
    instance-of v6, p1, Ljava/lang/Double;

    if-eqz v6, :cond_11

    sget-object v6, Lcom/flurry/org/apache/avro/Schema$Type;->DOUBLE:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-static {v6}, Lcom/flurry/org/apache/avro/Schema;->create(Lcom/flurry/org/apache/avro/Schema$Type;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v6

    goto/16 :goto_0

    :cond_11
    instance-of v6, p1, Ljava/lang/Boolean;

    if-eqz v6, :cond_12

    sget-object v6, Lcom/flurry/org/apache/avro/Schema$Type;->BOOLEAN:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-static {v6}, Lcom/flurry/org/apache/avro/Schema;->create(Lcom/flurry/org/apache/avro/Schema$Type;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v6

    goto/16 :goto_0

    :cond_12
    if-nez p1, :cond_13

    sget-object v6, Lcom/flurry/org/apache/avro/Schema$Type;->NULL:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-static {v6}, Lcom/flurry/org/apache/avro/Schema;->create(Lcom/flurry/org/apache/avro/Schema$Type;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v6

    goto/16 :goto_0

    :cond_13
    new-instance v6, Lcom/flurry/org/apache/avro/AvroTypeException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Can\'t create schema for: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lcom/flurry/org/apache/avro/AvroTypeException;-><init>(Ljava/lang/String;)V

    throw v6
.end method

.method protected instanceOf(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    sget-object v2, Lcom/flurry/org/apache/avro/generic/GenericData$1;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v3

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v3

    aget v2, v2, v3

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    new-instance v0, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_1
    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->isRecord(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    :cond_0
    :goto_0
    return v1

    :cond_1
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->getRecordSchema(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v2

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    :goto_1
    move v1, v0

    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->getRecordSchema(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v1

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_1

    :pswitch_2
    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->isEnum(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->getEnumSchema(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v1

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->isArray(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_0

    :pswitch_4
    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->isMap(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_0

    :pswitch_5
    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->isFixed(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->getFixedSchema(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v1

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema;->getFullName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_0

    :pswitch_6
    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->isString(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_0

    :pswitch_7
    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->isBytes(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_0

    :pswitch_8
    instance-of v1, p2, Ljava/lang/Integer;

    goto :goto_0

    :pswitch_9
    instance-of v1, p2, Ljava/lang/Long;

    goto :goto_0

    :pswitch_a
    instance-of v1, p2, Ljava/lang/Float;

    goto :goto_0

    :pswitch_b
    instance-of v1, p2, Ljava/lang/Double;

    goto :goto_0

    :pswitch_c
    instance-of v1, p2, Ljava/lang/Boolean;

    goto :goto_0

    :pswitch_d
    if-nez p2, :cond_4

    :goto_2
    move v1, v0

    goto :goto_0

    :cond_4
    move v0, v1

    goto :goto_2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
        :pswitch_d
    .end packed-switch
.end method

.method protected isArray(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Ljava/util/Collection;

    return v0
.end method

.method protected isBytes(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Ljava/nio/ByteBuffer;

    return v0
.end method

.method protected isEnum(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Lcom/flurry/org/apache/avro/generic/GenericEnumSymbol;

    return v0
.end method

.method protected isFixed(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Lcom/flurry/org/apache/avro/generic/GenericFixed;

    return v0
.end method

.method protected isMap(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Ljava/util/Map;

    return v0
.end method

.method protected isRecord(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Lcom/flurry/org/apache/avro/generic/IndexedRecord;

    return v0
.end method

.method protected isString(Ljava/lang/Object;)Z
    .locals 1

    instance-of v0, p1, Ljava/lang/CharSequence;

    return v0
.end method

.method public newRecord(Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema;)Ljava/lang/Object;
    .locals 2

    instance-of v1, p1, Lcom/flurry/org/apache/avro/generic/IndexedRecord;

    if-eqz v1, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/flurry/org/apache/avro/generic/IndexedRecord;

    invoke-interface {v0}, Lcom/flurry/org/apache/avro/generic/IndexedRecord;->getSchema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v1

    if-ne v1, p2, :cond_0

    :goto_0
    return-object v0

    :cond_0
    new-instance v0, Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    invoke-direct {v0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData$Record;-><init>(Lcom/flurry/org/apache/avro/Schema;)V

    goto :goto_0
.end method

.method public resolveUnion(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)I
    .locals 2

    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->getSchemaName(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/flurry/org/apache/avro/Schema;->getIndexNamed(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1

    :cond_0
    new-instance v1, Lcom/flurry/org/apache/avro/UnresolvedUnionException;

    invoke-direct {v1, p1, p2}, Lcom/flurry/org/apache/avro/UnresolvedUnionException;-><init>(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)V

    throw v1
.end method

.method public setField(Ljava/lang/Object;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/flurry/org/apache/avro/generic/IndexedRecord;

    invoke-interface {p1, p3, p4}, Lcom/flurry/org/apache/avro/generic/IndexedRecord;->put(ILjava/lang/Object;)V

    return-void
.end method

.method protected setField(Ljava/lang/Object;Ljava/lang/String;ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/flurry/org/apache/avro/generic/GenericData;->setField(Ljava/lang/Object;Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public toString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/flurry/org/apache/avro/generic/GenericData;->toString(Ljava/lang/Object;Ljava/lang/StringBuilder;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method protected toString(Ljava/lang/Object;Ljava/lang/StringBuilder;)V
    .locals 19

    invoke-virtual/range {p0 .. p1}, Lcom/flurry/org/apache/avro/generic/GenericData;->isRecord(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_2

    const-string/jumbo v17, "{"

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    invoke-virtual/range {p0 .. p1}, Lcom/flurry/org/apache/avro/generic/GenericData;->getRecordSchema(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/flurry/org/apache/avro/Schema;->getFields()Ljava/util/List;

    move-result-object v17

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_0
    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {v9}, Lcom/flurry/org/apache/avro/Schema$Field;->name()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v2}, Lcom/flurry/org/apache/avro/generic/GenericData;->toString(Ljava/lang/Object;Ljava/lang/StringBuilder;)V

    const-string v17, ": "

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Lcom/flurry/org/apache/avro/Schema$Field;->name()Ljava/lang/String;

    move-result-object v17

    invoke-virtual {v9}, Lcom/flurry/org/apache/avro/Schema$Field;->pos()I

    move-result v18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v17

    move/from16 v3, v18

    invoke-virtual {v0, v1, v2, v3}, Lcom/flurry/org/apache/avro/generic/GenericData;->getField(Ljava/lang/Object;Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v2}, Lcom/flurry/org/apache/avro/generic/GenericData;->toString(Ljava/lang/Object;Ljava/lang/StringBuilder;)V

    add-int/lit8 v6, v6, 0x1

    invoke-virtual/range {v16 .. v16}, Lcom/flurry/org/apache/avro/Schema;->getFields()Ljava/util/List;

    move-result-object v17

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v17

    move/from16 v0, v17

    if-ge v6, v0, :cond_0

    const-string v17, ", "

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const-string/jumbo v17, "}"

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    return-void

    :cond_2
    move-object/from16 v0, p1

    instance-of v0, v0, Ljava/util/Collection;

    move/from16 v17, v0

    if-eqz v17, :cond_5

    move-object/from16 v4, p1

    check-cast v4, Ljava/util/Collection;

    const-string v17, "["

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v17

    add-int/lit8 v17, v17, -0x1

    move/from16 v0, v17

    int-to-long v13, v0

    const/4 v10, 0x0

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_4

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual {v0, v7, v1}, Lcom/flurry/org/apache/avro/generic/GenericData;->toString(Ljava/lang/Object;Ljava/lang/StringBuilder;)V

    add-int/lit8 v11, v10, 0x1

    int-to-long v0, v10

    move-wide/from16 v17, v0

    cmp-long v17, v17, v13

    if-gez v17, :cond_3

    const-string v17, ", "

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    move v10, v11

    goto :goto_2

    :cond_4
    const-string v17, "]"

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_5
    move-object/from16 v0, p1

    instance-of v0, v0, Ljava/util/Map;

    move/from16 v17, v0

    if-eqz v17, :cond_8

    const-string/jumbo v17, "{"

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    move-object/from16 v15, p1

    check-cast v15, Ljava/util/Map;

    invoke-interface {v15}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v17

    invoke-interface/range {v17 .. v17}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_6
    :goto_3
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_7

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v2}, Lcom/flurry/org/apache/avro/generic/GenericData;->toString(Ljava/lang/Object;Ljava/lang/StringBuilder;)V

    const-string v17, ": "

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move-object/from16 v2, p2

    invoke-virtual {v0, v1, v2}, Lcom/flurry/org/apache/avro/generic/GenericData;->toString(Ljava/lang/Object;Ljava/lang/StringBuilder;)V

    add-int/lit8 v6, v6, 0x1

    invoke-interface {v15}, Ljava/util/Map;->size()I

    move-result v17

    move/from16 v0, v17

    if-ge v6, v0, :cond_6

    const-string v17, ", "

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_7
    const-string/jumbo v17, "}"

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_1

    :cond_8
    move-object/from16 v0, p1

    instance-of v0, v0, Ljava/lang/CharSequence;

    move/from16 v17, v0

    if-nez v17, :cond_9

    move-object/from16 v0, p1

    instance-of v0, v0, Lcom/flurry/org/apache/avro/generic/GenericEnumSymbol;

    move/from16 v17, v0

    if-eqz v17, :cond_a

    :cond_9
    const-string v17, "\""

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    move-object/from16 v2, p2

    invoke-direct {v0, v1, v2}, Lcom/flurry/org/apache/avro/generic/GenericData;->writeEscapedString(Ljava/lang/String;Ljava/lang/StringBuilder;)V

    const-string v17, "\""

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_1

    :cond_a
    move-object/from16 v0, p1

    instance-of v0, v0, Ljava/nio/ByteBuffer;

    move/from16 v17, v0

    if-eqz v17, :cond_c

    const-string/jumbo v17, "{\"bytes\": \""

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v5, p1

    check-cast v5, Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->position()I

    move-result v10

    :goto_4
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->limit()I

    move-result v17

    move/from16 v0, v17

    if-ge v10, v0, :cond_b

    invoke-virtual {v5, v10}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v17

    move/from16 v0, v17

    int-to-char v0, v0

    move/from16 v17, v0

    move-object/from16 v0, p2

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    :cond_b
    const-string v17, "\"}"

    move-object/from16 v0, p2

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_1

    :cond_c
    move-object/from16 v0, p2

    move-object/from16 v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto/16 :goto_1
.end method

.method public validate(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)Z
    .locals 11

    const/4 v6, 0x1

    const/4 v7, 0x0

    sget-object v8, Lcom/flurry/org/apache/avro/generic/GenericData$1;->$SwitchMap$org$apache$avro$Schema$Type:[I

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getType()Lcom/flurry/org/apache/avro/Schema$Type;

    move-result-object v9

    invoke-virtual {v9}, Lcom/flurry/org/apache/avro/Schema$Type;->ordinal()I

    move-result v9

    aget v8, v8, v9

    packed-switch v8, :pswitch_data_0

    :cond_0
    :goto_0
    return v7

    :pswitch_0
    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->isRecord(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFields()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v8

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/Schema$Field;->name()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/Schema$Field;->pos()I

    move-result v10

    invoke-virtual {p0, p2, v9, v10}, Lcom/flurry/org/apache/avro/generic/GenericData;->getField(Ljava/lang/Object;Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {p0, v8, v9}, Lcom/flurry/org/apache/avro/generic/GenericData;->validate(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1

    goto :goto_0

    :cond_2
    move v7, v6

    goto :goto_0

    :pswitch_1
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getEnumSymbols()Ljava/util/List;

    move-result-object v6

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    goto :goto_0

    :pswitch_2
    instance-of v8, p2, Ljava/util/Collection;

    if-eqz v8, :cond_0

    check-cast p2, Ljava/util/Collection;

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getElementType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v8

    invoke-virtual {p0, v8, v0}, Lcom/flurry/org/apache/avro/generic/GenericData;->validate(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    goto :goto_0

    :cond_4
    move v7, v6

    goto :goto_0

    :pswitch_3
    instance-of v8, p2, Ljava/util/Map;

    if-eqz v8, :cond_0

    move-object v4, p2

    check-cast v4, Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getValueType()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v8

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {p0, v8, v9}, Lcom/flurry/org/apache/avro/generic/GenericData;->validate(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    goto/16 :goto_0

    :cond_6
    move v7, v6

    goto/16 :goto_0

    :pswitch_4
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getTypes()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {p0, v5, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->validate(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    move v7, v6

    goto/16 :goto_0

    :pswitch_5
    instance-of v8, p2, Lcom/flurry/org/apache/avro/generic/GenericFixed;

    if-eqz v8, :cond_8

    check-cast p2, Lcom/flurry/org/apache/avro/generic/GenericFixed;

    invoke-interface {p2}, Lcom/flurry/org/apache/avro/generic/GenericFixed;->bytes()[B

    move-result-object v8

    array-length v8, v8

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema;->getFixedSize()I

    move-result v9

    if-ne v8, v9, :cond_8

    :goto_1
    move v7, v6

    goto/16 :goto_0

    :cond_8
    move v6, v7

    goto :goto_1

    :pswitch_6
    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->isString(Ljava/lang/Object;)Z

    move-result v7

    goto/16 :goto_0

    :pswitch_7
    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/generic/GenericData;->isBytes(Ljava/lang/Object;)Z

    move-result v7

    goto/16 :goto_0

    :pswitch_8
    instance-of v7, p2, Ljava/lang/Integer;

    goto/16 :goto_0

    :pswitch_9
    instance-of v7, p2, Ljava/lang/Long;

    goto/16 :goto_0

    :pswitch_a
    instance-of v7, p2, Ljava/lang/Float;

    goto/16 :goto_0

    :pswitch_b
    instance-of v7, p2, Ljava/lang/Double;

    goto/16 :goto_0

    :pswitch_c
    instance-of v7, p2, Ljava/lang/Boolean;

    goto/16 :goto_0

    :pswitch_d
    if-nez p2, :cond_9

    :goto_2
    move v7, v6

    goto/16 :goto_0

    :cond_9
    move v6, v7

    goto :goto_2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
        :pswitch_d
    .end packed-switch
.end method
