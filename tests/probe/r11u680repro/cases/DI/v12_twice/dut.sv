module core(output logic [7:0] o);
  logic [1:0][7:0] ini = '{default: 8'hA5};
  assign o = ini[1];
endmodule
module top(output logic [7:0] o, output logic [7:0] p);
  core u(.o);
  core v(.o(p));
endmodule
