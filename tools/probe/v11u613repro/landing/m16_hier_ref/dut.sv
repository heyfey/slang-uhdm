interface ifc; logic v; endinterface
module dut (output logic o); ifc a[2](); assign a[0].v = 1'b1; assign o = a[1].v; endmodule
