module top (output logic [31:0] o [1]);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  for (genvar i = 0; i < 1; i++) begin : g
    assign o[i] = f(1);
  end
endmodule
