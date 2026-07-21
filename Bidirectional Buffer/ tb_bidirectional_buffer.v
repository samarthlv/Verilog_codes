module tb_bidirectional_buffer;
    
    reg A, EN;
    wire Y;

    // Instantiate module
    bidirectional_buffer uut (.A(A), .EN(EN), .Y(Y));

    initial begin
        $monitor("Time=%0t | A=%b EN=%b | Y=%b", $time, A, EN, Y);

        A=0; EN=0; #10;  // Disabled -> Y = Z
        A=1; EN=0; #10;  // Disabled -> Y = Z
        A=0; EN=1; #10;  // Enabled -> Y follows A
        A=1; EN=1; #10;  // Enabled -> Y follows A
        $stop;
    end
endmodule
