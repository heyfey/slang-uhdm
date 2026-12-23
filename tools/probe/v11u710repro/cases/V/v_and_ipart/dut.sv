module top (output logic [7:0] o);
  function automatic logic [7:0] f();
    automatic logic [7:0] s;
    s = 8'h0b;
    s[2 +: 1] &= 1'b1;
    return s;
  endfunction
  localparam logic [7:0] A = f();
  assign o = A;
endmodule
