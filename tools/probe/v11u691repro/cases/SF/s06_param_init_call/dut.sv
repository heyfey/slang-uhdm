package pk;
  typedef logic [31:0] w_t;
  typedef w_t v_t;
  typedef logic [3:0][7:0] wa_t;
  function automatic w_t f(input w_t a);
    w_t s;
    s = 32'h10;
    return s + a;
  endfunction
endpackage
module dut (input logic [31:0] a, output logic [31:0] b);
  localparam pk::w_t P = pk::f(32'd3);
  assign b = a + P;
endmodule
