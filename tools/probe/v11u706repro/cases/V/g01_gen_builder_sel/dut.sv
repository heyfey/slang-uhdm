package pk;
  typedef struct packed { logic [7:0] x; logic [7:0] y; } cfg_t;
  function automatic cfg_t mk(input logic [7:0] v);
    cfg_t r;
    r.x = v;
    r.y = ~v;
    return r;
  endfunction
endpackage
module top #(parameter pk::cfg_t TC = pk::mk(8'h21)) (output logic [7:0] o [3], output logic [7:0] p);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i][3:0] = TC.x;
  end
  if (1) begin : gi
    assign p[7:4] = TC.y;
  end
endmodule
