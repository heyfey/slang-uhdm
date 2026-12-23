module sel #(
  parameter type DATA_TYPE = logic [3:0]
) (input logic [3:0] a, output logic [3:0] y);
  function automatic DATA_TYPE pass(DATA_TYPE v);
    return v;
  endfunction
  assign y = pass(a);
endmodule
module top (input logic [3:0] a, output logic [3:0] y);
  sel #(.DATA_TYPE(logic [3:0])) u (.a, .y);
endmodule
