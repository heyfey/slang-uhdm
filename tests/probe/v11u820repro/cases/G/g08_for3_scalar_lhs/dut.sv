module top (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    logic [31:0] w;
    assign w = f(1);
  end
  assign o = g[0].w;
endmodule
