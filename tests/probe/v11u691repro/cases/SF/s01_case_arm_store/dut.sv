package pk;
  typedef logic [31:0] w_t;
  typedef w_t v_t;
  typedef logic [3:0][7:0] wa_t;
  function automatic w_t f(input w_t a);
    w_t s;
    case (a[0])
      1'b0: s = 32'h1;
      default: s = 32'h2;
    endcase
    return s ^ a;
  endfunction
endpackage
module dut import pk::*; (input w_t a, output w_t b);
  assign b = f(a);
endmodule
