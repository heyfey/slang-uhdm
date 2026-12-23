package pa;
  typedef enum logic [3:0] { E0 = 4'd0, E5 = 4'd5, E9 = 4'd9 } e_t;
  function automatic e_t fe(int unsigned n);
    automatic e_t r;
    r = E0;
    if (n > 2) r = E9; else if (n > 0) r = E5;
    return r;
  endfunction
endpackage
module top (output logic [3:0] o);
  localparam pa::e_t D = pa::fe(3);
  assign o = '0;
endmodule
