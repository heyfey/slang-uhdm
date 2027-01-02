module top(input a, output b);
  integer iv = 1;
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : g
    assign #(iv+1) bb[k] = a;
  end
endmodule
