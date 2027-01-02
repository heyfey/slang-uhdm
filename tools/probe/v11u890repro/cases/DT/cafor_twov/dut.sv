module top(input a, output b);
  integer iv = 1;
  wire [3:0] wn;
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : g
    assign #(iv,wn) bb[k] = a;
  end
endmodule
