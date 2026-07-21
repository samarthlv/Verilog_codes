module tb_ripplecarry_adder_4bit;
    reg [3:0] A, B;
    reg Cin;
    wire [3:0] SUM;
    wire Cout;

    initial begin
       $dumpfile("wave.vcd"); // Name of the VCD file to create
       $dumpvars(0, tb_ripplecarry_adder_4bit); // Module instance to dump
    end

    // Instantiate module
    ripplecarry_adder_4bit uut (.A(A), .B(B), .Cin(Cin), .SUM(SUM), .Cout(Cout) );

    initial begin
        $monitor("Time=%0t | A=%b B=%b Cin=%b | SUM=%b Cout=%b",
                  $time, A, B, Cin, SUM, Cout);

        // Test cases
        A=4'b0000; B=4'b0000; Cin=0; #10;
        A=4'b0101; B=4'b0011; Cin=0; #10;
        A=4'b1111; B=4'b0001; Cin=0; #10;
        A=4'b1010; B=4'b0101; Cin=1; #10;
        A=4'b1111; B=4'b1111; Cin=1; #10;
        $stop;
    end
endmodule



