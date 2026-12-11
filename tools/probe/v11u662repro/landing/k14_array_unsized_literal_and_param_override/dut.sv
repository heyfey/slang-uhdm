module ch #(parameter logic [3:0] P = 'h5)(input logic a, output logic [3:0] y);
  assign y = a ? P : 'h0;
endmodule
module top(input logic [2:0] a, output logic [3:0] o [3]);
  ch #(.P('hA)) c [2:0] (.a(a), .y(o));
endmodule
