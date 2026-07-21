// 2-to-4 Decoder (Dataflow)
module decoder2to4(
    input A, B,      // 2-bit input
    output D0, D1, D2, D3  // 4 outputs
);
    assign D0 = (~A & ~B);  
    assign D1 = (~A &  B);  
    assign D2 = ( A & ~B);  
    assign D3 = ( A &  B);  
endmodule
