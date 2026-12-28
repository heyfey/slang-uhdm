module top (input logic [7:0] b, input logic [7:0] c, output logic [7:0] y);
  localparam int P = 8;
  typedef logic [7:0] t_t;
  let w(x) = 8'($clog2(x));
  function automatic logic [7:0] f(logic [7:0] a);
    return w(a);
  endfunction
  assign y = f(b);
endmodule
