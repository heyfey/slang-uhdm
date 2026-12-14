interface lnk #(parameter int N = 1) (input logic clk);
  typedef struct packed { logic [3:0] tag; logic ok; } msg_t;
  msg_t box [0:N];
  modport rd (input box);
endinterface
module sink (lnk.rd r, output logic o);
  assign o = r.box[0].ok;
endmodule
module top (input logic clk, output logic o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    lnk #(.N(i)) l (.clk(clk));
    sink s (.r(l), .o(o[i]));
  end
endmodule
