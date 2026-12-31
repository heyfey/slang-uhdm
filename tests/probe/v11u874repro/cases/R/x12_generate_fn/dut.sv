module m;
  for (genvar i = 0; i < 3; i++) begin : g
    function logic [3:0] f();
    endfunction
  end
  if (1) begin : h
    function virtual ifc k();
    endfunction
  end
endmodule
interface ifc;
endinterface
