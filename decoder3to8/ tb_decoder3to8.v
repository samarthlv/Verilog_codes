module tb_decoder3to8;
    reg A, B, C;
    wire D0, D1, D2, D3, D4, D5, D6, D7;

    // Instantiate module
    decoder3to8 uut (.A(A), .B(B), .C(C), .D0(D0), .D1(D1), .D2(D2), .D3(D3), .D4(D4), .D5(D5), .D6(D6), .D7(D7));

    initial begin
        $monitor("Time=%0t | A=%b B=%b C=%b | D0=%b D1=%b D2=%b D3=%b D4=%b D5=%b D6=%b D7=%b",
                  $time, A, B, C, D0, D1, D2, D3, D4, D5, D6, D7);

        // Apply all input combinations
        A=0; B=0; C=0; #10;
        A=0; B=0; C=1; #10;
        A=0; B=1; C=0; #10;
        A=0; B=1; C=1; #10;
        A=1; B=0; C=0; #10;
        A=1; B=0; C=1; #10;
        A=1; B=1; C=0; #10;
        A=1; B=1; C=1; #10;
        $stop;
    end
endmodule
