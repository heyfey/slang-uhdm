module leaf #(parameter int W = 3) (output logic [W-1:0] o);
  interface class ic #(type K = shortint, parameter int Q = 4);
  endclass
  interface class id #(type K = byte);
  endclass
  parameter type T = logic;
  assign o = '0;
endmodule
module top (output logic [2:0] o, output logic [4:0] p);
  leaf u0 (.o(o));
  for (genvar i = 0; i < 2; i++) begin : g
    logic [4:0] w;
    leaf #(.W(5)) u1 (.o(w));
  end
  assign p = g[0].w;
endmodule
