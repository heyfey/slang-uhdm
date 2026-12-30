module top(input logic [7:0] a, output logic z);
  always_comb
    if (a inside {[8'd10 +/- 8'd2], [8'd200 : 8'd210]}) z = 1'b1;
    else z = 1'b0;
endmodule
