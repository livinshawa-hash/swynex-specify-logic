`timescale 1ns/1ns
module tb_controller;
  reg clk=0, reset=0, enable=0, input_a=0, input_b=0;
  wire y;
  integer fails=0;
  controller dut(.clk(clk),.reset(reset),.enable(enable),.input_a(input_a),.input_b(input_b),.y(y));
  always #5 clk=~clk;   // 10 ns period

  task check(input [23:0] id, input r, e, a, b, exp);
    begin
      @(negedge clk); reset=r; enable=e; input_a=a; input_b=b;
      @(posedge clk); #1;
      $display("%s reset=%b enable=%b a=%b b=%b expected=%b observed=%b %s",
               id,r,e,a,b,exp,y,(y===exp)?"PASS":"FAIL");
      if (y!==exp) fails=fails+1;
    end
  endtask

  initial begin
    $dumpfile("dump.vcd"); $dumpvars(0, tb_controller);
    $display("--- Full truth table ---");
    check("T01",1'b0,1'b0,1'b0,1'b0,1'b0);
    check("T02",1'b0,1'b0,1'b0,1'b1,1'b0);
    check("T03",1'b0,1'b0,1'b1,1'b0,1'b0);
    check("T04",1'b0,1'b0,1'b1,1'b1,1'b0);
    check("T05",1'b0,1'b1,1'b0,1'b0,1'b0);
    check("T06",1'b0,1'b1,1'b0,1'b1,1'b0);
    check("T07",1'b0,1'b1,1'b1,1'b0,1'b0);
    check("T08",1'b0,1'b1,1'b1,1'b1,1'b1);
    check("T09",1'b1,1'b0,1'b0,1'b0,1'b0);
    check("T10",1'b1,1'b0,1'b0,1'b1,1'b0);
    check("T11",1'b1,1'b0,1'b1,1'b0,1'b0);
    check("T12",1'b1,1'b0,1'b1,1'b1,1'b0);
    check("T13",1'b1,1'b1,1'b0,1'b0,1'b0);
    check("T14",1'b1,1'b1,1'b0,1'b1,1'b0);
    check("T15",1'b1,1'b1,1'b1,1'b0,1'b0);
    check("T16",1'b1,1'b1,1'b1,1'b1,1'b0);
    $display("Truth table failures: %0d", fails);

    $display("--- V1 normal input ---");
    check("V1 ",0,1,1,1,1);

    $display("--- V2 missing input (input_a unknown) ---");
    @(negedge clk); reset=0; enable=1; input_a=1'bx; input_b=1;
    @(posedge clk); #1;
    $display("V2  a=x expected=x observed=%b %s", y, (y===1'bx)?"PASS":"FAIL");

    $display("--- V3 constraint violation: reset pulse misses clock edge ---");
    check("V3a",0,1,1,1,1);
    @(negedge clk); reset=1; #2; reset=0;   // 2 ns pulse, no rising edge
    @(posedge clk); #1;
    $display("V3  short reset expected=1 (ignored) observed=%b %s", y, (y===1'b1)?"PASS":"FAIL");
    $finish;
  end
endmodule
