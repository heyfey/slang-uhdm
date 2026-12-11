package pk;
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
endpackage
interface bus(output logic [31:0] o);
  localparam int unsigned P = pk::fw(1);
  assign o = P;
endinterface
module top(output logic [31:0] o);
  bus b(o);
endmodule
