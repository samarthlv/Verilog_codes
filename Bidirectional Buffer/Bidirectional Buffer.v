// Bidirectional Buffer 
module bidirectional_buffer(
    input A,        // Input data
    input EN,       // Enable signal
    output Y        // Output data
);
    assign Y = (EN) ? A : 1'bz;   // If EN=1 pass A, else high-impedance
endmodule
