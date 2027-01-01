module top #(parameter P = 1) (input logic a, output logic b);
  logic c;
  task t;
    begin
      c = 1;
    end
  endtask
  if (P == 1) begin
    assign b = a;
  end
endmodule
