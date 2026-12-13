module top (output logic [7:0] o0, o1, o2);
  function automatic logic [7:0] fa();
    automatic logic [7:0] s;
    s = 8'h0f;
    s[7:4] += 4'd3;
    return s;
  endfunction
  function automatic logic [7:0] fo();
    automatic logic [7:0] s;
    s = 8'h0f;
    s[3:0] |= 4'd1;
    return s;
  endfunction
  function automatic logic [7:0] fs();
    automatic logic [7:0] s;
    s = 8'h01;
    s[1] <<= 1;
    return s;
  endfunction
  localparam logic [7:0] A = fa();
  localparam logic [7:0] B = fo();
  localparam logic [7:0] C = fs();
  assign o0 = A;
  assign o1 = B;
  assign o2 = C;
endmodule
