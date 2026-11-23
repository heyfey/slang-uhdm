interface ifc;
  function automatic logic [5:0] f(input int x);
    f = x + 1;
  endfunction
  localparam P = f(3);
  logic [7:0] q;
  if (P != 0) begin : g_q
    assign q = 1;
  end
endinterface
module dut(output logic [7:0] y);
  ifc i();
  assign y = i.q;
endmodule
