// 3-to-8 Decoder
module decoder3to8(
    input A, B, C,         // 3-bit input
    output D0, D1, D2, D3, D4, D5, D6, D7 // 8 outputs
);
    assign D0 = (~A & ~B & ~C);
    assign D1 = (~A & ~B &  C);
    assign D2 = (~A &  B & ~C);
    assign D3 = (~A &  B &  C);
    assign D4 = ( A & ~B & ~C);
    assign D5 = ( A & ~B &  C);
    assign D6 = ( A &  B & ~C);
    assign D7 = ( A &  B &  C);
endmodule
