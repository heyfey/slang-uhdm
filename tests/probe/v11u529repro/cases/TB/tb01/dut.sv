module top(input logic [1:0] sel, output logic [7:0] o);
  typedef logic [7:0] tab_t [4];
  function automatic logic [7:0] pick(input logic [1:0] s);
    tab_t t;
    t[0] = 8'h11; t[1] = 8'h22; t[2] = 8'h33; t[3] = 8'h44;
    return t[s];
  endfunction
  assign o = pick(sel);
endmodule
