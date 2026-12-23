module top(input logic k, output logic [3:0] z);
  for (genvar x = 0; x < 2; x++) begin : ox
    for (genvar y = 0; y < 2; y++) begin : oy
      enum bit {LO, HI} p;
      assign p = k ? HI : LO;
      assign z[2*x+y] = p;
    end
  end
endmodule
