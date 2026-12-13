module top (output logic [7:0] o);
  function automatic logic [7:0] f();
    automatic logic [7:0] s;
    s = 8'h0b;
    for (int i = 0; i < 8; i++) s[i] |= (i > 5);
    return s;
  endfunction
  localparam logic [7:0] A = f();
  assign o = A;
endmodule
