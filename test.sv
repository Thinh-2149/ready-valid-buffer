`timescale 1ns/1ps
module test;
 logic clk=0,reset,in_valid,out_ready; logic [7:0] in_data; wire in_ready,out_valid; wire [7:0] out_data;
 circuit dut(.*);
 logic [20:0] cases [0:69];
 logic [9:0] expected;
 integer i, trace;
 initial begin
  $readmemh("vectors.hex", cases);
  $dumpfile("trace.vcd"); $dumpvars(0, test);
  trace=$fopen("trace.tsv","w");
  if (!trace) $fatal(1,"Cannot open trace.tsv");
  $fdisplay(trace,"cycle\tinputs\toutputs");
  for(i=0;i<70;i=i+1) begin
   {reset,in_valid,out_ready,in_data,expected}=cases[i];
   #5; clk=1; #5;
   if ({in_ready,out_valid,out_data} !== expected)
    $fatal(1,"Vector %0d: expected %h got %h",i,expected,{in_ready,out_valid,out_data});
   $fdisplay(trace,"%0d\t%h\t%h",i,{reset,in_valid,out_ready,in_data},{in_ready,out_valid,out_data});
   clk=0;
  end
  $fclose(trace); $display("PASS: 70 vectors"); $finish;
 end
endmodule
