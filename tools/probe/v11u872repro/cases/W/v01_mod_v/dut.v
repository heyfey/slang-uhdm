module a #(parameter size= 8, parameter type TP = logic [7:0]) (input [size:0] a, output TP b);
endmodule
module top ();
wire [8:0] a;
logic [7:0] b;
a aa (.*);
endmodule
