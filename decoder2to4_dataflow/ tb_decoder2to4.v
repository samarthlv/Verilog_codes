module tb_decoder2to4;
    reg A, B;
    wire D0, D1, D2, D3;

    // Instantiate module
    decoder2to4 uut (.A(A), .B(B), .D0(D0), .D1(D1), .D2(D2), .D3(D3));

    initial begin
        $monitor("Time=%0t | A=%b B=%b | D0=%b D1=%b D2=%b D3=%b",
                  $time, A, B, D0, D1, D2, D3);

        // Apply inputs
        A=0; B=0; #10;
        A=0; B=1; #10;
        A=1; B=0; #10;
        A=1; B=1; #10;
        $stop;
    end
endmodule
