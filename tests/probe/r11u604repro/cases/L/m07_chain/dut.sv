package p;
  typedef struct packed { int unsigned W; } cfg_t;
endpackage
interface bus_if #(parameter p::cfg_t CFG = '{W: 8}, parameter int W = 8);
  logic [15:0] d;
endinterface
module child (bus_if sub, output logic [7:0] o);
  for (genvar i = 0; i < sub.CFG.W; i++) begin : g
    assign o[i] = sub.d[i];
  end
endmodule
module top (output logic [7:0] o);
  bus_if b ();
  child c (.sub(b), .o(o));
endmodule
