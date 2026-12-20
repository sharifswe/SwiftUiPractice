//
//  ErrorHandling.swift
//  SwiftUIPractice
//
//  Created by Sharif Sharipov on 19/12/26.
//
import Combine

enum NumberError: Error{
    case operationFailed
}

let numberpublisher = [1,2,3,4,5].publisher

numberpublisher.tryMap{}
