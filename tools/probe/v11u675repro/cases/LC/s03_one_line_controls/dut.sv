module top (output logic [7:0] y);
  parameter string S = "first second";
  (* note = "on a net" *) wire w;
  (* k = "v w", m = 1 *) logic q;
  string t;
  initial begin
    t = "left right";
    $display("shown here", y);
  end
  assign y = 8'd1;
endmodule
