interface ifc #(parameter W = 3);
  function automatic logic [W-1:0] f(input int x);
    f = x + 1;
  endfunction
  localparam P = f(2);
  logic [7:0] q;
endinterface
module dut(output logic [7:0] y);
  ifc #(.W(3)) i();
  ifc #(.W(9)) j();
  assign y = i.q;
endmodule
