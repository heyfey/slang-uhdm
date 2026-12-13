module top (output logic [1:0] o);
  function automatic logic [1:0] f();
    automatic logic [1:0] s;
    s[0] |= 1'b0;
    s[1] |= 1'b1;
    return s;
  endfunction
  localparam logic [1:0] X = f();
  assign o = X;
endmodule
