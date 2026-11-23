module dut(input logic a, output logic y, z);
  initial begin
    (* f1 *) fork
      (* b1 *) begin
        y = a;
      end
      z = ~a;
    join_none
  end
endmodule
