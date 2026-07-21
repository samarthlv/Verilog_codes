//  4-bit Ripple Carry Adder
module ripplecarry_adder_4bit(
    input [3:0] A, B,    // 4-bit inputs
    input Cin,           // Carry input
    output [3:0] SUM,    // 4-bit sum
    output Cout          // Final carry out
   );
    wire C1, C2, C3;  // internal carries

    // Bit 0
    assign SUM[0] = A[0] ^ B[0] ^ Cin;
    assign C1     = (A[0] & B[0]) | (A[0] & Cin) | (B[0] & Cin);

    // Bit 1
    assign SUM[1] = A[1] ^ B[1] ^ C1;
    assign C2     = (A[1] & B[1]) | (A[1] & C1) | (B[1] & C1);

    // Bit 2
    assign SUM[2] = A[2] ^ B[2] ^ C2;
    assign C3     = (A[2] & B[2]) | (A[2] & C2) | (B[2] & C2);

    // Bit 3
    assign SUM[3] = A[3] ^ B[3] ^ C3;
    assign Cout   = (A[3] & B[3]) | (A[3] & C3) | (B[3] & C3);
endmodule

