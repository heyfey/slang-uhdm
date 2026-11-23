module sub #(parameter type T = logic [3:0]) (inout wire T [1:0] io, input logic en, input T [1:0] d);
  assign io = en ? d : 'z;
endmodule
module top(inout wire [7:0] io, input logic en, input logic [7:0] d);
  sub u(.io(io), .en(en), .d(d));
endmodule
