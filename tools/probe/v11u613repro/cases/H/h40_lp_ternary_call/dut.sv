interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module ob #(parameter int PT = 0, parameter int CH = 2) (input logic clk, output logic [7:0] o);
  function automatic bit is_local(int p); return p == 4; endfunction
  localparam int SW = (is_local(PT)) ? CH : 1;
  ifc x[SW] (.clk(clk));
  assign o = x[0].d;
endmodule
module top (input logic clk, output logic [7:0] o, output logic [7:0] p);
  ob #(.PT(4)) a (.clk(clk), .o(o));
  ob #(.PT(1)) b (.clk(clk), .o(p));
endmodule
