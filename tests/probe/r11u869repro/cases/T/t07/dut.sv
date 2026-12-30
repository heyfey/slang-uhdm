module top(input logic [7:0] a, output logic z);
  always_comb
    if (a inside {[8'd100 +/- 8'd5]}) z = 1'b1;
    else z = 1'b0;
endmodule
