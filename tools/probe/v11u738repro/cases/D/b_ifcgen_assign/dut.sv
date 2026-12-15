interface ifc #(parameter int P = 1) ();
  logic [3:0] flit [3];
  logic [3:0] hd [3];
  for (genvar i = 0; i < 3; ++i) begin : g_debug
    localparam int FLIT_INDEX = 2;
    assign hd[i] = flit[FLIT_INDEX];
  end
endinterface
module dut (output logic o);
  for (genvar k = 0; k < 2; k++) begin : gk
    ifc #(.P(1)) a ();
  end
  assign o = 1'b0;
endmodule
