interface ifc;
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  localparam int unsigned P = fw(1);
  logic [31:0] x;
  assign x = P;
endinterface
module top(output logic [31:0] o);
  ifc i();
  assign o = i.x;
endmodule
