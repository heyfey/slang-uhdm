module sel #(
  parameter type T = logic [3:0]
)(input T i, output T [1:0] o);
  task automatic put(input T data, output T [1:0] q);
    T [1:0] d;
    d[0] = data;
    d[1] = data;
    q = d;
  endtask
  always_comb put(i, o);
endmodule
module top(input logic [3:0] i, output logic [1:0][3:0] o);
  sel s(.i(i), .o(o));
endmodule
