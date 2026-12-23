module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] k();
    return 4'd5;
  endfunction
  child u(.i(k()), .o(y));
endmodule
