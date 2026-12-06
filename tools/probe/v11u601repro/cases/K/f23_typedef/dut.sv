package pk;
  localparam int W = 2 * 6;
  typedef bit [W-1:0] v_t;
  function automatic v_t f(int n);
    v_t l;
    l = '0;
    return l;
  endfunction
endpackage
module dut(output logic [11:0] y1);
  assign y1 = pk::f(1);
endmodule
