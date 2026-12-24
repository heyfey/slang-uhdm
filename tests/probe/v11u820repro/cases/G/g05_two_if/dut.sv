module top (output logic [31:0] o [2]);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  if (1) begin : g
    assign o[0] = f(1);
  end
  if (1) begin : h
    assign o[1] = f(1);
  end
endmodule
