module half_adder(input a, b, output sum, carry);
  xor g1(sum, a, b);
  and g2(carry, a, b);
endmodule

 initial begin
       $dumpfile("wave.vcd"); // Name of the VCD file to create
       $dumpvars(0, full_adder_using_half_adder.v); // Module instance to dump
    end

// Full Adder (structural)
module full_adder(input a, b, cin, output sum, cout);
  wire s1, c1, c2;


  half_adder ha1 (.a(a), .b(b), .sum(s1), .carry(c1));
  half_adder ha2 (.a(s1), .b(cin), .sum(sum), .carry(c2));
  or g1(cout, c1, c2)
endmodule
