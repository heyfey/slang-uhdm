interface ifc #(parameter int unsigned IX = 3) (input logic [15:0] d);
  logic [15:0] q;
  for (genvar b = 0; b < 2; b++) begin : g
    assign q[IX+b] = d[b];
  end
endinterface
module dut (input logic [15:0] d);
  ifc i (.d(d));
endmodule
