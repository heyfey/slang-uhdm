module sel #(
  parameter type T = logic [3:0]
)(input T i, output T [1:0][1:0] o);
  function automatic T [1:0][1:0] fill(T data);
    T [1:0][1:0] d;
    d[0][0] = data;
    d[0][1] = data;
    d[1][0] = data;
    d[1][1] = data;
    return d;
  endfunction
  assign o = fill(i);
endmodule
module top(input logic [3:0] i, output logic [1:0][1:0][3:0] o);
  sel #(.T(logic [3:0])) s(.i(i), .o(o));
endmodule
