module dut(input logic a, output logic y);
  task automatic t(input logic x, output logic o);
    (* tk *) begin
      o = ~x;
    end
  endtask
  always_comb t(a, y);
endmodule
