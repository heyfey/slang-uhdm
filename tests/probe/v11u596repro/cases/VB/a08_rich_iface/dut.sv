interface rich #(parameter int N = 3) (input logic clk);
  wire [N-1:0] w;
  logic [7:0] data;
  int cnt;
  clocking cb @(posedge clk);
    input data;
  endclocking
  function automatic logic [7:0] get();
    return data;
  endfunction
  modport mp (input data, import get);
endinterface
module user (interface port_r, output logic [7:0] q);
  assign q = port_r.get();
endmodule
module tuser (rich port_t, output logic [7:0] q);
  assign q = port_t.data;
endmodule
module top (input logic clk, output logic [7:0] q, output logic [7:0] r);
  rich rx (.clk(clk));
  user u (.port_r(rx), .q(q));
  tuser t (.port_t(rx), .q(r));
endmodule
