module m #(parameter bit [3:0][1:0] SP = '0) (output logic [7:0] o);
  assign o = SP;
endmodule
module dut (output logic [7:0] o);
  localparam bit [3:0][1:0] T = '{2'h2, 2'h2, 2'h1, 2'h1};
  m #(.SP(T)) u (.o(o));
endmodule
